{
  "version": "1.2",
  "package": {
    "name": "",
    "version": "",
    "description": "",
    "author": "",
    "image": ""
  },
  "design": {
    "board": "iCEBreaker",
    "graph": {
      "blocks": [
        {
          "id": "32c1dbaa-7e0f-45b4-9955-b95572098496",
          "type": "basic.output",
          "data": {
            "name": "pmod",
            "virtual": false,
            "range": "[6:0]",
            "pins": [
              {
                "index": "6",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "5",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "4",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ]
          },
          "position": {
            "x": 504,
            "y": 88
          }
        },
        {
          "id": "a87bb483-2b5f-4007-b1fa-20993ba09ab4",
          "type": "basic.input",
          "data": {
            "name": "",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "CLK",
                "value": "35"
              }
            ],
            "clock": false
          },
          "position": {
            "x": -256,
            "y": 456
          }
        },
        {
          "id": "8d2e4275-9184-461d-accf-a2c50d0f78ed",
          "type": "basic.output",
          "data": {
            "name": "p",
            "virtual": false,
            "range": "[3:0]",
            "pins": [
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ]
          },
          "position": {
            "x": 512,
            "y": 688
          }
        },
        {
          "id": "7f9f7ea1-d3fb-4320-8ec0-71cc0dca136c",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "clk_i"
                }
              ],
              "out": [
                {
                  "name": "Seg",
                  "range": "[6:0]",
                  "size": 7
                },
                {
                  "name": "Dig",
                  "range": "[3:0]",
                  "size": 4
                }
              ]
            },
            "params": [],
            "code": "//=====================================================\r\nreg rQ2H, rQ2K;\r\nreg [27:0] CounterH, CounterK;\r\nparameter fin    = 12_000_000; // Freq Input\r\nparameter foutH  = 10;         // Freq Output\r\nparameter foutK  = 2_000;      // Freq Output\r\nparameter ConstH = fin/(2*foutH);\r\nparameter ConstK = fin/(2*foutK);\r\n\r\nalways@(posedge clk_i) begin\r\n    CounterH <= CounterH + 1;\r\n    if ( CounterH == ConstH) begin\r\n        CounterH <= 0;\r\n        rQ2H <= ~rQ2H;\r\n    end\r\n    CounterK <= CounterK + 1;\r\n    if ( CounterK == ConstK) begin\r\n        CounterK <= 0;\r\n        rQ2K <= ~rQ2K;\r\n    end\r\nend\r\n\r\n//=====================================================\r\nreg[1:0] dispSel; // 2 bit reg for display select\r\nreg[3:0] rw, rs, ru, rt; // 4 bit reg for counting\r\nalways@(posedge rQ2K)\r\n    dispSel <= dispSel+1;\r\nalways@(posedge rQ2H) begin\r\n    rt <= (rt < 9) ? rt+1 : 'b0;\r\n    ru <= (rt < 9) ? ru :\r\n          (ru < 9) ? (ru + 1) : 'b0;\r\n    rs <= (rt < 9) ? rs :\r\n          (ru < 9) ? rs :\r\n          (rs < 9) ? (rs + 1) : 'b0;\r\n    rw <= (rt < 9) ? rw :\r\n          (ru < 9) ? rw :\r\n          (rs < 9) ? rw :\r\n          (rw < 9) ? (rw + 1) : 'b0;\r\nend\r\n\r\n//=====================================================\r\nreg [3:0] DataOut;\r\nalways@(*)\r\n    DataOut <= (dispSel == 0) ? rt :\r\n               (dispSel == 1) ? ru :\r\n               (dispSel == 2) ? rs : rw;\r\n\r\n//=====================================================\r\nassign Dig\r\n    = (dispSel == 0) ? 4'b0111 :\r\n      (dispSel == 1) ? 4'b1011 :\r\n      (dispSel == 2) ? 4'b1101 : 4'b1110;\r\n\r\nassign Seg\r\n    = (DataOut == 4'b0000) ? 7'h7E :\r\n      (DataOut == 4'b0001) ? 7'h30 :\r\n      (DataOut == 4'b0010) ? 7'h6D :\r\n      (DataOut == 4'b0011) ? 7'h79 :\r\n      (DataOut == 4'b0100) ? 7'h33 :\r\n      (DataOut == 4'b0101) ? 7'h5B :\r\n      (DataOut == 4'b0110) ? 7'h5F :\r\n      (DataOut == 4'b0111) ? 7'h70 :\r\n      (DataOut == 4'b1000) ? 7'h7F :\r\n      (DataOut == 4'b1001) ? 7'h7B :\r\n      (DataOut == 4'b1010) ? 7'h77 :\r\n      (DataOut == 4'b1011) ? 7'h1F :\r\n      (DataOut == 4'b1100) ? 7'h4E :\r\n      (DataOut == 4'b1101) ? 7'h3D :\r\n      (DataOut == 4'b1110) ? 7'h4F :\r\n      (DataOut == 4'b1111) ? 7'h47 : 7'h00;"
          },
          "position": {
            "x": -120,
            "y": -64
          },
          "size": {
            "width": 552,
            "height": 1104
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "a87bb483-2b5f-4007-b1fa-20993ba09ab4",
            "port": "out"
          },
          "target": {
            "block": "7f9f7ea1-d3fb-4320-8ec0-71cc0dca136c",
            "port": "clk_i"
          }
        },
        {
          "source": {
            "block": "7f9f7ea1-d3fb-4320-8ec0-71cc0dca136c",
            "port": "Seg"
          },
          "target": {
            "block": "32c1dbaa-7e0f-45b4-9955-b95572098496",
            "port": "in"
          },
          "size": 7
        },
        {
          "source": {
            "block": "7f9f7ea1-d3fb-4320-8ec0-71cc0dca136c",
            "port": "Dig"
          },
          "target": {
            "block": "8d2e4275-9184-461d-accf-a2c50d0f78ed",
            "port": "in"
          },
          "size": 4
        }
      ]
    }
  },
  "dependencies": {}
}