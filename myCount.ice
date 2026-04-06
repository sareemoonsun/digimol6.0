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
          "id": "d9ecd287-6e4d-464b-b1bf-3f9df49af3aa",
          "type": "basic.output",
          "data": {
            "name": "led",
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
            "x": 624,
            "y": 104
          }
        },
        {
          "id": "9a3dde8c-fddf-411a-ba9c-3126e7f537ca",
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
            "x": 112,
            "y": 216
          }
        },
        {
          "id": "c1062d47-bb43-4b26-90ff-a7fe0044cc4c",
          "type": "basic.output",
          "data": {
            "name": "c_out",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ]
          },
          "position": {
            "x": 624,
            "y": 280
          }
        },
        {
          "id": "4ba6908c-083b-4662-b65a-b31bd9007474",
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
                  "name": "Out",
                  "range": "[3:0]",
                  "size": 4
                },
                {
                  "name": "Co"
                }
              ]
            },
            "params": [],
            "code": "reg [3:0] rCount;\r\nreg rCarry;\r\n\r\nalways@(posedge clk_i) begin\r\n    rCount <= rCount + 1;\r\n    if (rCount == 9) begin\r\n        rCount <= 0;\r\n        rCarry <= 1;\r\n    end\r\n    else rCarry <= 0;\r\nend\r\n\r\nassign Out = rCount;\r\nassign Co  = rCarry;"
          },
          "position": {
            "x": 248,
            "y": 120
          },
          "size": {
            "width": 312,
            "height": 256
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "9a3dde8c-fddf-411a-ba9c-3126e7f537ca",
            "port": "out"
          },
          "target": {
            "block": "4ba6908c-083b-4662-b65a-b31bd9007474",
            "port": "clk_i"
          }
        },
        {
          "source": {
            "block": "4ba6908c-083b-4662-b65a-b31bd9007474",
            "port": "Out"
          },
          "target": {
            "block": "d9ecd287-6e4d-464b-b1bf-3f9df49af3aa",
            "port": "in"
          },
          "size": 4
        },
        {
          "source": {
            "block": "4ba6908c-083b-4662-b65a-b31bd9007474",
            "port": "Co"
          },
          "target": {
            "block": "c1062d47-bb43-4b26-90ff-a7fe0044cc4c",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {}
}