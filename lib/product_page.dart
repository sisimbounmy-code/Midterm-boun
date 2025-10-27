import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String price;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
  });
}

const List<Product> _products = [
  Product(
    id: 1,
    name: 'ກ້ອງຖ່າຍຮູບ DSLR',
    price: '1,500,000 ກີບ',
    imageUrl:
        'https://png.pngtree.com/png-vector/20240406/ourlarge/pngtree-dslr-camera-isolated-on-transparent-background-3d-rendering-png-image_12260400.png',
  ),
  Product(
    id: 2,
    name: 'ໂມງອັດສະລິຍະ',
    price: '450,000 ກີບ',
    imageUrl:
        'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxITEhUSEBEVFhIXFRgXFxgXFxUZGRcYGBgWGhYYFhcYHSkgGhomGxgXIjEhJSorLi4vGB8zODMsNyktLisBCgoKBQUFDgUFDisZExkrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrK//AABEIAQMAwgMBIgACEQEDEQH/xAAcAAEAAgMBAQEAAAAAAAAAAAAABgcEBQgDAgH/xABJEAACAQMCAwUFAwkCDAcAAAABAgMABBESIQUxQQYHEyJRIzJhcYEUQpEIM1JicoKSobEkQxUlU2NzoqOywcLS8RZUZHST0dP/xAAUAQEAAAAAAAAAAAAAAAAAAAAA/8QAFBEBAAAAAAAAAAAAAAAAAAAAAP/aAAwDAQACEQMRAD8AvGlKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKUClKGgUqKcf7cW1sCWkUDfBOWLaSVbQinJUMCCzFVyOZqOJ2p4ld72VhNoPKSc+Eo356EZNS/KRuh3oLLeQD3iB8zivA8Qi/yqfRgf6VAU7Mcal8z3tvbH/MxK5+TFlBPz15r1HdzcsMycavtXXRJKq/RTIQKCcDiUP+UUfPb+te0Vyje66t8mB/pUCHdnIPd4xfg/6Vx/usDXm/Yvisf5ji3iDOyzoWyP15JPFY/IYoLGpVZPxLjtqfbWaTRjm0BIIGd/KC2dugiUfGsrhnenbtlZ1aJ1OGEmlCDgbZJKA74w7IfhQWHSsWwv45l1RMGHX1HwIO4rKoFKUoFKUoFKUoFKUoFKUoFKUoFKV53E6orPIwVFBZmYgBQBkkk8gBQelafthfNBY3U0Zw8dvK6n0YISP518cE7U2127JbszaV1aipVWGSp0lsFsEb4Fa/vSkYcLuVTd5FWMDqfEdVYD90sfpQaPun4FC1utzLGrzAqsbMAdCIiqgXoCFwMj0+ebHqJ92A/wAXxjSRjynI5lQqsR9QfqDUsoFKUoFKUoFarjnZ21u103MKvtgNuHXn7si4ZeZ5Hqa2tKCoOwsBseNXVhHIWgRV0htIOl0ice6APK0oA+vqat+qjtGx2ous5GqOPT8fZ2QOPXr+Bq280H7SvlJAd1II+G9fVApSlApSlApSlApSlApSlAr5dAQQwBBGCDuCDzBFfVRvtd22tOHr7d9UpGViTBdvjgnCj4nFBXHA+EXHD73ZgIYpCis7D2kWxIRFyztpIBKj3lOcVKO2PF1lUeJItvDob3yhm84KkrGc+GdJI1Nq2dhp61VPGu3U08ztaxCEyk+WLUzuWAByep25KBzbY5r9sOwPFrjztB4YO+Z3CE5/VGXH1AoJ3wzvOtrSFbeG2zGgGgrKWJLFjJ4mtFJfVklhkNqzms/h3fJaswWaNox67nH0xv8ASqR41w+W1meCdQJFxkgkqQRkMhOMgj4dCOlYJl9eX9KDsOyvI5kWSJw6MMhgcgiveqU7s24vBZ3LQ22YvDZ4RMSpMmh/zSYywLaTvpB6HfbZP3oNEmuQEAYGHGHBxnTh1iBbHTP40Fs0qGdhO3K8Rd1jRtKICzaQArE4CnDMDkAkYP3TkDbO87V2dzNayxWcqxTsuFdtW3rgrupPLVg49DQRztP3o2drIYUzNKpwwT3VPoWwct8BmtXad8MBOJYGUfBgSPocGqQ49wa5s5fBuomjffGfdcdSj8nG/MfXFbPsx2Our1DJbtCFDFDrcqdQAOMBT0IoLNv5IL++W6tgyTqsYLIUkIEbsSqlH0M2knK5zlUwW3Uz7iHHImiKxyZYg69HvxgAl8owyrbEaWGdRxXPHFuzd/w/2k8bIoIAlRw6A9BrU5X94CvsdpvG0fbNRkTAW5j2uEUdM5AkXc+VuvpQXt2JtpC807HCFiiKpyCoI0k7AeUAIMbbH1qW1F+7m/iksoxHdC4KDSzAaWG5xqTmpx0P0JqUUClKUClKUClKUClKUClKUEC72e254fAscGPtU2oIefhqMapMEEEgkAA7ZOdwCK5yvLx5HZ5HZ3Y5ZmJJJ65Jqx+/1H/wjEWPlNsuj6PJr/niq84Zwua4fw7aF5ZP0UUnH7RGyj4nAoNt2F46tndrNJnQUdGwMkasEED5qB9alfGu9y5ceHZwiPJwHf2khzsNMfug+mdVZ3ZjuSnfD8QmEK/5OLDSfvOQUU/IN86ze9DsFb2VvDd2MJXwHAlwzFmVtg+SffDYwdsavhQaXhXdpxXiL+PfOYQQPPMA0hHQLCuNIGTsxXnyq1Oy3dtw+yIdIvFmH97N52B9VX3U+gz8a8+G94Vr9ijuJ5FD40yAFdnXY5JIVc7MATkhhgGoLx/vrbJW1j2/SG34O4O3L+7HLY9aC7q0fEJFN5CrMNCwTO2T5SS0SDIOx2Lc/jXOXEe8PiMxJabG/QMwHyWQso/CtQOM3bcp5D+yQB+C4FB1lYJbJkQCFMnJEYQZPqdPM1mg1x817dDcySj5sf8AjXvZdpL2L83PIuOWnbf1zHg/zoOrOM8Ht7qJobqJZI25hhy+Kkbq3xGCKgtr2Ml4brNkhuLZn1mPyi4j/ZY4Eyj9FiGHQnka24L3v8RhwHdZlGNpFycDmAQQ2fiWPyqyOzvfJYzDFyGt3Azv5oztuAwGR+8oHLc0Ec7U96kSE26WpnGkrKJtUQGecbROhYnHPkPTNVDPIpZjGmhCSVQMW0jooY7nHqauP/wWOM3T3Nw7xDfWyYJYkDw40JyoWNQqk43cS9CDUK7Z9215w/LhfHthyljByo/zqc0+e6/EcqDRdnuOz2sqzW8hRx16MP0WHVa6T7B9sI+IQ6gAk6YEsec4P6SnqprlhWPPOanPdPxBk4lbBWIDsyMAfeUxvsR6A4b92g6VpSlApSlApSlApSlApSlBH+03Y6zv3he7jL+Dq0gMyghtOQ+kgkZUHFbXhvDYbdBHbxJEg+6ihR/LrWXXldXCRo0kjBUUFmYnAAHMmgXM6xqXdgqKMknkBVM94/emjiS1tkWRTlX1DKkfr/X7g39SpytR/vK7x5LxzDbFkt1PyZiOp9D/AE5c81GezXZhp/aSnw7cbluRYDnpJ2C+rH/sGAFubyQe9K4GAAAqRr6KBhI1+Ax9akVn2JVQGuphvyRNt/QMd2P7IqW2ti/hhLJEjQMFGpW1Odi4iQAsz6TkFgc88afNUr4X2UwxctoyACSVkl2JILM2UQ7nbzjYbjFBBLLgkKhTBalgcYdgAORIyz5fG3PTWyhjbdc2yEAYBnBzz22UY3GKsm07PW6hcRq+ORf2mPTSXyF/dxXjxS4lhurGKIgRTPMki6R9yCSRSG+75lAPyoK8SB2RCzW4ZwMoZsFCVLEFsEbYxy5143HZ1nzqtgwGMshjkAyMjzHSx2wdh1FTmy4nc+JZiQyF7kyLPBJGqeCIkJeSLA1aBJpXLM6sGXBycnfz8DgbJMSgkYLL5Gx6a0w386Ch7rsjHKMxHBxqwQ2cHkSj4dRUX4r2fmg3K5X1G4/Hp9fxroji3CI9UaPJG5JPhxTMiuW0n806jVkLrxsT11DGRoZOEuPE8TDAOdMeG8dI2OI9W5E5JwMr8cM5GKCp+xfbq74c/sm1Qk5eF/dPxB5o3xH1Bronsd2wtuIxeJbth1wJIm2dCfUdV9GGx36ggUr2p7Chl8W1x18o5HGxC+jZyCp65GxqD8I4pcWc4mgcxzRnH/Urr1U9Qf8A6NB0F2x7p7O7zJb4trj9JFzG/wC3FkDP6y4PrnlWi7t+7e5tL8y3arohUmJ0YFZGcMmw5jClsgjmRjNTfu/7ZRcSt/ETCzJgTRZ3RjyI9UbBwfgRzBqUUClKUClKUClKUClKUClKUCqO76+25ZzYWz+RD7Zgfecfc+S7fvfFas7vB7RCwsZbgY8TGiIHrK+ybdQN2PwU1y5bQSTyhASZJH5nfc5LM38yaDbdkez/ANofXIMQJ73QMRvpz0UDcn02q1eG8NMpXA3BBjhK4BUcpJQRlY8e76EDm3lXE4HZwIfsiONUMaSGMaS7l2xEuluep8Ftx76ZIDE1Y3DIUjVjJJH4gAaZgwAXngbnKxr5gAfiTuSaBwzhKx5Y+aQgBnxgkDkqj7qDoo+ZJOScXglnH9s4guhdLNb6hpGGzD5iw65z1rfW8isoZGDKeRUgg/IjY1gW/BdEk8q3E2ubGr81hcbIUHh7aV2Gc7c8negw+75f8WWP/tYf9wV68ZsJnurOSNFMcMkjSEtg4eJ4wEGNyC2Tkjb1rO4LwxbaFII2do4wFTWQSqgYVcgDIA9d/jWdQRnhMPEBNrngtQHY+JIJ5HdYxqKRxqYlAA2HPc6m5mpLiv2lBG+1CD7Tw0/+qf8AnbT1uL2wSQDUN1OpWGzI3qp6HGx6EEgggkV8cQ4TFM8UkgbVC2uMh3XS2MasKQCcEjfoSOtZxoIbfWjJI5cF5nIwqjC3CqMeQE4SdRzLHcDc6APDgHeF2MEyfarVfaAZIwVLqM5BU7hwcgg7ggg9atvjV9AqushfyKJGaNC5hGTpkOAcYwTjB2ByMZrRLeoGiDvra4bDFVzGH0Bo5kI2WGRdKjJJJZNyQ5Ic/dj+0kthdJcw742dOQeMka0Px9D0IFdX8I4lHcwxzwtqjkQOp+BHIjoRyI6EVzh3r9l/stx40a4hmJPwV+o+u5/71K/yfu02Gk4fI2zZlhz0YY8VB8xhgPg5oLwpSlApSlApSlApSlApSlBRH5QPGS9xDaKfLEniOP15Nlz8lB/jrR92PDRmW6ZSwQaFA5k4BYD4nKqPia0Xb2/8fiV3KSd52UZ9IsRj+SCrR7CcNVLS0VwdMmJZAFcnGky5wgJ2cw70Ew7PWDBgsmk+DzZScPPKNTvgjK4Rthk7S4z5RjS8QjxxfA2WSay8UAbMEgvnj1fDxUT6gVLuz8WIEO+XBkOolm9oS4BY7nAYLv0UV8t2fhMsszFy8oj1ec4HhEtEUx7hUkkEeu+aDH7OM32niKf3a3SFPgXtbeSQAdMuxb5sa39Y9jZpEulM7ksSSWZmY5LMx3J/4AAYAArIoFKUoFKUoFKUoIz2j+zh5I/tCQT3EOiR2l0hYhlfEEbNpMu5VTj55C4PoLaEW1ubbH2VoIoATqINu6gQNzDEglQCSMCRia3U1nE5y8SMeWWRSfxIpdWqyRtEdlZCm22AQRtjligh/bDghvbCWF95kDDJGPax8m+AYBX+TCueOz/FXtLmK5UHVDIGI5HA2dfquofWuoODvliPD0CSJHIwoHiL5JsYOesY39K5t7ecO+z8QuY8beKXHyfzY+QJI+lB1nBKrqrocqwDA+oIyD+FelRDul4iZ+E2rMfMqNE2+fzTsgJz1Kqp+tS+gUpSgUpSgUpSgUNK/GXII9aDjHUz5LHLNkk+rNuT+JrpFrd0ibw9IEdnKu4J97wwuCDsfZ/Gub7ZgApPIAH8MZrpDjdrHqMzK5kS1uPCK+KRuU1hlj2Ybp72w586DcXPHtMs8MEHiC1RWm8+jTqXWscS6TrfwwW3KjdRnc43kEququhyrKGUjqCMg/gainH7RUlvGt5ZEuLi3AaIJnx3CvHCYXI8rjZWxkBQpIX3qkPBLHwLaC3znwoY4s+vhoq5/lQZtftfMjhQWYgKBkkkAAepJ5VA+P8Ae5w23OmNnuX3z4GkoMesjEKf3c0E+qP9s+1kXD4leRTJJI2iKJdi7dd/uqOp/kar2LvN4renHDeHKqcvEfU6jfmZDojX5ZJ5861Xa7sbxm6jSa7uUuJQ2lIEAAUMMkI2lVZtuWDsPeoJt2L70I7y5+yT2/gTHPh4kWVHIBJQsAMNgH1Bwd87VYNc59z/AGbkmvIrnlDBIST1Z1XZQBy94Ek10ZQKV+UoFaOXiFyjIXjQK914Kx83MRyFmVw2M4HiEadhleY1VvKi3EOFzTMQYFWf7Qji7XwxiGObWigg+IX8L2ZUjHmbcg7hl2AxNGCw968VVxuB4wbOc5IGF/EVSHfpbheJkj78COfnrlX/AJauvh9vGblZREBLqux4uFyyCUjQGByRqIOD1qm+/wAI/wAJqB0tYwfn4s5/oaCwPyfrjVw50/QuHH8So/8AzVZtVb+TzGRYTE8mumI+kUQ/qDVpUClKUClKUClKUClKUHIXaaw8G7uYMYCTSqAOi6zpH8JFdDcFuTPbWM3l9tAI5M50+1hBk2BBPtIgOfWqp78OEmHiZlA8lwiyDbbUgEbgfwof3ql3dBem54dLaZ9rBJlNyNmbxYSSDkDxVYbdBQWZwiVmhj1HzBQr/tp5X/1lNZgrT8EuU1FUVljkHixhhpxyEy6eYIbDHPMyN6VHLHjJF0kMzSR3Ru5EMjFzbTxgufDibPh6tOhRHs6sN8nUSDjPYH7W39uvbqdekYZIYgQekaKc/M7/ABr34d3a8PiIK2kZOc5k1Sn/AGpYfyqaUoMeCxRcbcuWeny9PpXnY+0cy/dGVi+WfO/1IwPgPjX5xFy2mFDhpM6iPuxjGs/AnIUfE56VmxIFAAGFAAAHIAchQVX+T5vYzE/+ab+cMNWpVS/k7Sf2W5X0nQ/xRL/01bVApSlAr5llCqXY4VQWJ9ABkn8KiPbO+zoUiVUjvLHlFNpkb7Vbk+YJpZQDgYJy2RzUZ3d/dCSOMICVmAkIYaCIQFd9QfGnIKphsYL9KDy4HC2tdZGUgBIAxpedtbrkHBxoH8XXNc+97l8JuK3BGMIUi2Od0UavwYsPpXQK3cdvaTXki6FYPOwwAQoXyDA+94arkfpE1yxdPJPOzYzNNKWwOZklbOP4mxQdG9yFoU4RCT/ePK/LoZGUfiFB+tTysHgfDhb28NuvKKJIxz30qBnf5VnUClKUClKUClKUClKUFed9vZ77TYGdB7W1Jl5bmPHthn00gN+4Kpvu57S/YL5JXPsX9lN/o2Oz/utpb5BvWupnXIwRkHYiuXu8rsmeH3jIo/s8uXhPQKT5o/mhOPkVoL3vraSOfxBOqwFTJEpChBcZ1PmTmEkTVsP0pDz01+WXCPFhWNnBtxOJgjRsJVZJfF8NnLe8svNsZI266jCe6HtelxCOGXj+0UD7OxO7qp1KoJ5SxkAqeeFH6JqeM8sUjO7AvgAoAFFwo2EiE7CfkNPLkp2KsA39fuk14286uupDkfUEHqGB3Vh1B3FRPjvZ+ya4ije2ikubiZpXkdEaRYovO51YzpGI4h6BxzwTQTGhGdqGsfiF8kEbSyE6UGdhkkkgKqjqxYgAdSRQVR+Tsh8C6PrJEv1WNif94Vb9Vr3KxFEv0KMum/kG+nGwC6QQdyuN+m4wT0sqg+XcKMsQBsMkgDJOAN/UnFfME6uMoysMkZUgjKnDDI6ggisDtFw/x4DFojcM8WVlAZCBKhOpT7wABOOuMbVicEvfDa4tpfCVLYRlXRfCj8N01AFckKVwRscEYOBQZ3GrKKWP27sscbLKSG04MTB0Yn9VlDY+HWtYbZriVQzyI2dUybAfZwHWOGTIIOtssSvo4zgCvS9u2lcIqsHBVoYyuC5GCJpgR5YlPTmD+uUA9eL8QWyhJ/OTyMdK5wZZSOZOfIgUbnkiL8Nwg/fZ2jCx/ZFbYASTfLPsYj+3IMn9WNvWoP3KdnjdcQE7jMVt7Vj0MrZEY/HU37o9a0HajiT3dyI4iZiZPeUb3E74Usq9FGBGg6Io9TXRXd52WXh1mkGxlb2kzD70jAZAP6IACj4LnqaCTUpSgUpSgUpSgUpSgUpSgVou2fZiLiFs1vLsfejcAFo3HJh/QjqCRW9pQcg8W4ZcWVwYZgY54mBBUkbg5SSNuoOMg/8AEEVdXd/3hRX6JacQIS6GPDkB0iVhsGRh7kvw65ONsgbPvmsbJ7MNdA+PnRbMmPE8RuS77FM4yDty5HFc+cV4bJBI8M2ksrFG0sHTUMFlDDYsDsR0INB03xXxLbxJ2ErsAMPCgbWFyFWaEEZO/vjHzQbV9IIluRdzhlkNv4aOra4PDD62dCBlCxZMs2BsoBOMmo+wvevc2+Ibs/aIRsC7BZVHoJG2f5OQf1ulWvwfi1hctqtZ/AnYZMe0bsM5JMLjS4yffUHns29BIopAwDKQynkQQQfkRsa0fbuzaWxkVA5IaGQiPIcrFNHI4j0769KNjG+cYr7fgsi8kiZi4ZpFaSCRvNqbJTOSd98jnyFFSdScLdhMDAD2smDk5w0hLEYxzoIz3c2+m7vjAzNbNK5OSxjMhlYqYydifD94j9XO4qwT69Kjdsb14h4sdysurzKJLPTp19HXS2Sm+3InHxrIXg7s2oxR4wuPHkluCrAtuEbbOD0YcqD04jdQzp4SqZtTDSULKgdDqRvHGysrJkFSWBGwrV8MtTI8qrGSRIrCfVmAthD4gJJeaVCoXzbDSACgyK2tzaW8SKLycOowESQqEJG4VYl987bA6iMbVqO0vbiK2TzuLdCvlMi5nYbY8G1974apNIB6EUG7urqO2HWW4cZ5jW+nmzHkkS777KufU4NC943bb7RI8cEusEaJZlyFKg5MMGf7rIBZ+chA+6FAwu1nbia7LQ26vHA584J1z3B3x4zjoN8Rr5QDjljFid13dYIil7f6Wl2aKHYrGeYeTo0g6Dkp9TjAffc13emAC/vI8TMPYRsN4lP32B5SEchzUH1JAtulKBSlKBSlKBSlKBSlKBSlKBX4xAGScAda/axuJ2KTwyQSZ0SIyNgkHSwIOCOWxoKM45fy8Yvy0Os28R0Qac5AJ3kUEj2rlcryAUBjsuasngHYC2jhMdzDG4ddJjIDIg57Ejd87lxjfcYwAN12c7M29kmiBfXzNu2Cc4z+GfXA9ABuaCke1vco41ScNl1Dn4Mp3+SS8j8A38VVzdfbrAiK4jeNc5Ec6B4iR1QPlM/rIc/GutK854FdSrqrKeasAQfmDQc4cH7y5osBhOu/9zcMVPoBFdLKqj4KVqT2vfIBzebPrJbQuB/8U6E/hU74n3X8JmJLWao3rEzx/wCqhCk/EitDc9yHD2OUmuUHoHRv5uhNBqm75Y8HMjn/AEdmFP8AtLoitPxDvd1AhVvJMgghpYrdd+v9nTxAfk9Sle42x63V0frD/wDnW1tO57hKe9DJJ+3NJjPrhCPw5UFM3fb2+lcrbhIHfy/2dGM7g5wDO5aVjudwR1xitp2d7qOI3jeLc5gRjlpJiWlb4hM6s/tEV0BwrgltbDTbW8UQ/URVz8yBk1sKCrLvuztrOLVBqLYGZ380kTgkrJgY9nvhkGPL8RmpH3e8WZ0e3l2liYgrnOBtsD1G4II2IZSOdS8io9F2WVLtLmKTQFBBUD3lOryE/ohjkemSOWnSEipSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlApSlB//2Q==',
  ),
  Product(
    id: 3,
    name: 'ຫູຟັງໄຮ້ສາຍ',
    price: '280,000 ກີບ',
    imageUrl:
        'data:image/jpeg;base64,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',
  ),
  Product(
    id: 4,
    name: 'ຄອມພິວເຕີໂນດບຸກ',
    price: '5,500,000 ກີບ',
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRv20z5nOGRcuEc1wa8usw4XbcsD3Rpj7g3rw&s',
  ),
];

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  Widget _buildProductCard(Product product) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      // ໃຊ້ CircularProgressIndicator (Widget ຫຼາກຫຼາຍ)
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.teal,
                      ),
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                          : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.error)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Chip(
                    label: Text(
                      product.price,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    backgroundColor: Colors.teal.shade700,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        const SliverToBoxAdapter(
          // ໃຊ້ SliverToBoxAdapter
          child: Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: Text(
              'ສິນຄ້າໃໝ່ລ່າສຸດ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.teal,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(10.0),
          // ໃຊ້ SliverGrid (Widget ພິເສດ/ນອກເໜືອ)
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 0.75,
            ),
            delegate: SliverChildBuilderDelegate((
              BuildContext context,
              int index,
            ) {
              return _buildProductCard(_products[index]);
            }, childCount: _products.length),
          ),
        ),
      ],
    );
  }
}
