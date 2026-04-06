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
          "id": "80c558c9-a468-45f6-928e-0e29bb5e5978",
          "type": "basic.output",
          "data": {
            "name": "2hz",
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
            "x": 784,
            "y": 200
          }
        },
        {
          "id": "6de794eb-fb52-49f3-b600-2358c9220b82",
          "type": "basic.input",
          "data": {
            "name": "orgclock",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "clock": false
          },
          "position": {
            "x": 96,
            "y": 320
          }
        },
        {
          "id": "5d59c3db-994e-4b64-9889-a787cfeac332",
          "type": "basic.output",
          "data": {
            "name": "2khz",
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
            "x": 784,
            "y": 432
          }
        },
        {
          "id": "886b4a93-2899-4d97-a12e-86bab054e6a2",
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
                  "name": "clk_2Hz"
                },
                {
                  "name": "clk_2kHz"
                }
              ]
            },
            "params": [],
            "code": "reg rQ2H = 1'b0;\r\nreg rQ2K = 1'b0;\r\nreg [27:0] CounterH;\r\nreg [27:0] CounterK;\r\nparameter fin    = 12_000_000; // Freq Input\r\nparameter foutH  = 2;          // Freq Output\r\nparameter foutK  = 2_000;      // Freq Output\r\nparameter ConstH = fin/(2*foutH);\r\nparameter ConstK = fin/(2*foutK);\r\n\r\nalways@(posedge clk_i)\r\nbegin\r\n    CounterH <= CounterH + 1;\r\n    if ( CounterH == ConstH)\r\n    begin\r\n        CounterH <= 0;\r\n        rQ2H <= ~rQ2H;\r\n    end\r\n\r\n    CounterK <= CounterK + 1;\r\n    if ( CounterK == ConstK)\r\n    begin\r\n        CounterK <= 0;\r\n        rQ2K <= ~rQ2K;\r\n    end\r\nend\r\n\r\nassign clk_2kHz = rQ2K;\r\nassign clk_2Hz  = rQ2H;"
          },
          "position": {
            "x": 248,
            "y": 112
          },
          "size": {
            "width": 464,
            "height": 472
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "6de794eb-fb52-49f3-b600-2358c9220b82",
            "port": "out"
          },
          "target": {
            "block": "886b4a93-2899-4d97-a12e-86bab054e6a2",
            "port": "clk_i"
          }
        },
        {
          "source": {
            "block": "886b4a93-2899-4d97-a12e-86bab054e6a2",
            "port": "clk_2Hz"
          },
          "target": {
            "block": "80c558c9-a468-45f6-928e-0e29bb5e5978",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "886b4a93-2899-4d97-a12e-86bab054e6a2",
            "port": "clk_2kHz"
          },
          "target": {
            "block": "5d59c3db-994e-4b64-9889-a787cfeac332",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {}
}