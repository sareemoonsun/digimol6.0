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
          "id": "dd0744d3-527b-4375-9e5c-a355cac33365",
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
            "x": 824,
            "y": 160
          }
        },
        {
          "id": "328a6e03-df5e-4698-9129-74b06c81ff57",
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
            "x": 88,
            "y": 472
          }
        },
        {
          "id": "d1b2a673-10c6-4fdd-b79c-1ee639053cb2",
          "type": "basic.output",
          "data": {
            "name": "p",
            "virtual": false,
            "range": "[1:0]",
            "pins": [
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
            "x": 840,
            "y": 664
          }
        },
        {
          "id": "c730d13d-5c27-451a-95c5-ad5b96965e3c",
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
                  "range": "[1:0]",
                  "size": 2
                }
              ]
            },
            "params": [],
            "code": "//=====================================================\r\nreg rQ2H, rQ2K;\r\nreg [27:0] CounterH, CounterK;\r\nparameter fin    = 12_000_000; // Freq Input\r\nparameter foutH  = 5;          // Freq Output\r\nparameter foutK  = 2_000;      // Freq Output\r\nparameter ConstH = fin/(2*foutH);\r\nparameter ConstK = fin/(2*foutK);\r\n\r\nalways@(posedge clk_i) begin\r\n    CounterH <= CounterH + 1;\r\n    if ( CounterH == ConstH) begin\r\n        CounterH <= 0;\r\n        rQ2H <= ~rQ2H;\r\n    end\r\n    CounterK <= CounterK + 1;\r\n    if ( CounterK == ConstK) begin\r\n        CounterK <= 0;\r\n        rQ2K <= ~rQ2K;\r\n    end\r\nend\r\n\r\n//=====================================================\r\nreg[3:0] rw, rs, ru, rt; // 4 bit reg for counting\r\nalways@(posedge rQ2H) begin\r\n    rt <= (rt < 9) ? rt + 1 : 'b0;\r\n    ru <= (rt < 9) ? ru : (ru < 9) ? (ru + 1) : 'b0;\r\nend\r\n\r\n//=====================================================\r\nreg [3:0] DataOut;\r\n\r\nalways@(*)\r\n    DataOut <= (rQ2K == 0) ? rt : ru ;\r\n\r\n//=====================================================\r\nassign Dig\r\n    = (rQ2K == 0) ? 2'b01 : 2'b10 ;\r\nassign Seg\r\n    = (DataOut == 4'b0000) ? 7'h7E :\r\n      (DataOut == 4'b0001) ? 7'h30 :\r\n      (DataOut == 4'b0010) ? 7'h6D :\r\n      (DataOut == 4'b0011) ? 7'h79 :\r\n      (DataOut == 4'b0100) ? 7'h33 :\r\n      (DataOut == 4'b0101) ? 7'h5B :\r\n      (DataOut == 4'b0110) ? 7'h5F :\r\n      (DataOut == 4'b0111) ? 7'h70 :\r\n      (DataOut == 4'b1000) ? 7'h7F :\r\n      (DataOut == 4'b1001) ? 7'h7B :\r\n      (DataOut == 4'b1010) ? 7'h77 :\r\n      (DataOut == 4'b1011) ? 7'h1F :\r\n      (DataOut == 4'b1100) ? 7'h4E :\r\n      (DataOut == 4'b1101) ? 7'h3D :\r\n      (DataOut == 4'b1110) ? 7'h4F :\r\n      (DataOut == 4'b1111) ? 7'h47 : 7'h00;"
          },
          "position": {
            "x": 232,
            "y": 72
          },
          "size": {
            "width": 528,
            "height": 856
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "328a6e03-df5e-4698-9129-74b06c81ff57",
            "port": "out"
          },
          "target": {
            "block": "c730d13d-5c27-451a-95c5-ad5b96965e3c",
            "port": "clk_i"
          }
        },
        {
          "source": {
            "block": "c730d13d-5c27-451a-95c5-ad5b96965e3c",
            "port": "Dig"
          },
          "target": {
            "block": "d1b2a673-10c6-4fdd-b79c-1ee639053cb2",
            "port": "in"
          },
          "size": 2
        },
        {
          "source": {
            "block": "c730d13d-5c27-451a-95c5-ad5b96965e3c",
            "port": "Seg"
          },
          "target": {
            "block": "dd0744d3-527b-4375-9e5c-a355cac33365",
            "port": "in"
          },
          "size": 7
        }
      ]
    }
  },
  "dependencies": {}
}