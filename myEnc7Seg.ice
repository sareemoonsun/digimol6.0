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
          "id": "d72f175a-a53c-4374-9fc3-9960a45f5aaf",
          "type": "basic.output",
          "data": {
            "name": "di",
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
            "x": 752,
            "y": 216
          }
        },
        {
          "id": "0828f97a-70a2-43d4-b4e6-d551719386fa",
          "type": "basic.input",
          "data": {
            "name": "ai",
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
            ],
            "clock": false
          },
          "position": {
            "x": 144,
            "y": 264
          }
        },
        {
          "id": "ac21d3d8-06ee-440b-a19c-7de4055a3fe7",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "AI",
                  "range": "[3:0]",
                  "size": 4
                }
              ],
              "out": [
                {
                  "name": "DO",
                  "range": "[6:0]",
                  "size": 7
                }
              ]
            },
            "params": [],
            "code": "assign DO\r\n    = (AI == 4'b0000) ? 7'h7E :\r\n      (AI == 4'b0001) ? 7'h30 :\r\n      (AI == 4'b0010) ? 7'h6D :\r\n      (AI == 4'b0011) ? 7'h79 :\r\n      (AI == 4'b0100) ? 7'h33 :\r\n      (AI == 4'b0101) ? 7'h5B :\r\n      (AI == 4'b0110) ? 7'h5F :\r\n      (AI == 4'b0111) ? 7'h70 :\r\n      (AI == 4'b1000) ? 7'h7F :\r\n      (AI == 4'b1001) ? 7'h7B :\r\n      (AI == 4'b1010) ? 7'h77 :\r\n      (AI == 4'b1011) ? 7'h1F :\r\n      (AI == 4'b1100) ? 7'h4E :\r\n      (AI == 4'b1101) ? 7'h3D :\r\n      (AI == 4'b1110) ? 7'h4F :\r\n      (AI == 4'b1111) ? 7'h47 : 7'h00;"
          },
          "position": {
            "x": 296,
            "y": 192
          },
          "size": {
            "width": 392,
            "height": 296
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "0828f97a-70a2-43d4-b4e6-d551719386fa",
            "port": "out"
          },
          "target": {
            "block": "ac21d3d8-06ee-440b-a19c-7de4055a3fe7",
            "port": "AI"
          },
          "size": 4
        },
        {
          "source": {
            "block": "ac21d3d8-06ee-440b-a19c-7de4055a3fe7",
            "port": "DO"
          },
          "target": {
            "block": "d72f175a-a53c-4374-9fc3-9960a45f5aaf",
            "port": "in"
          },
          "size": 7
        }
      ]
    }
  },
  "dependencies": {}
}