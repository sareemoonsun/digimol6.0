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
          "id": "1b1bc95f-7a5f-4c1b-84d4-789f23b22371",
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
            "x": 696,
            "y": 328
          }
        },
        {
          "id": "1cf0567e-2a2e-47bc-af95-12cd3060c2d5",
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
            "x": -112,
            "y": 424
          }
        },
        {
          "id": "7bdc4701-ffae-44d2-a295-a88c5511d0ac",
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
                }
              ]
            },
            "params": [],
            "code": "//=====================================================\r\nreg rQ2H = 1'b0;\r\nreg [27:0] CounterH;\r\nparameter fin    = 12_000_000; // Freq Input\r\nparameter foutH  = 2;          // Freq Output\r\nparameter ConstH = fin/(2*foutH);\r\nalways@(posedge clk_i) begin\r\n    CounterH <= CounterH + 1;\r\n    if ( CounterH == ConstH) begin\r\n        CounterH <= 0;\r\n        rQ2H <= ~rQ2H;\r\n    end\r\nend\r\n\r\n//=====================================================\r\nreg [3:0] rCount;\r\nalways@(posedge rQ2H) begin\r\n    rCount <= rCount + 1;\r\n    if (rCount == 9) begin\r\n        rCount <= 0;\r\n    end\r\nend\r\n\r\n//=====================================================\r\nreg [3:0] DataIn;\r\nalways@(*)\r\n    DataIn <= rCount;\r\n\r\n//=====================================================\r\nassign Seg\r\n    = (DataIn == 4'b0000) ? 7'h7E :\r\n      (DataIn == 4'b0001) ? 7'h30 :\r\n      (DataIn == 4'b0010) ? 7'h6D :\r\n      (DataIn == 4'b0011) ? 7'h79 :\r\n      (DataIn == 4'b0100) ? 7'h33 :\r\n      (DataIn == 4'b0101) ? 7'h5B :\r\n      (DataIn == 4'b0110) ? 7'h5F :\r\n      (DataIn == 4'b0111) ? 7'h70 :\r\n      (DataIn == 4'b1000) ? 7'h7F :\r\n      (DataIn == 4'b1001) ? 7'h7B :\r\n      (DataIn == 4'b1010) ? 7'h77 :\r\n      (DataIn == 4'b1011) ? 7'h1F :\r\n      (DataIn == 4'b1100) ? 7'h4E :\r\n      (DataIn == 4'b1101) ? 7'h3D :\r\n      (DataIn == 4'b1110) ? 7'h4F :\r\n      (DataIn == 4'b1111) ? 7'h47 : 7'h00;"
          },
          "position": {
            "x": 48,
            "y": 40
          },
          "size": {
            "width": 584,
            "height": 824
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "1cf0567e-2a2e-47bc-af95-12cd3060c2d5",
            "port": "out"
          },
          "target": {
            "block": "7bdc4701-ffae-44d2-a295-a88c5511d0ac",
            "port": "clk_i"
          }
        },
        {
          "source": {
            "block": "7bdc4701-ffae-44d2-a295-a88c5511d0ac",
            "port": "Seg"
          },
          "target": {
            "block": "1b1bc95f-7a5f-4c1b-84d4-789f23b22371",
            "port": "in"
          },
          "size": 7
        }
      ]
    }
  },
  "dependencies": {}
}