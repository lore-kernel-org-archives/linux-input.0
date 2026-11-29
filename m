Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949861;
	b=0TI8mSp3EY6YbWcZ40+7H0XQ8iXnY1ndviGgdUteMccVIYjachM2r72nHWHFpW/LeGsE
	 fot8imw9OfqwZxrFHW9sVhqA8JkIjgIxAv17EKtOIDkF2nV9mxU5zv+OS2lOdtff+O6h5
	 toNdamGh0Rm67AgWyrIfPPPyG/4kz4WsjLAOj++0fuzccJTVHSAAOvB1++cBiRgZ4eHhx
	 f3w1gt8yiXopx13e9mLyCj4Z5Wrsyv+Yo3ftWuKwSnmghCIkUB53es/gF9jMBv7b/YOq9
	 ujoAi1wCEk/G7rjc2XCJ+GDpdKc4wBfmh3wGtaMh6FrlX83KJvJhaALQdSQkaFOOGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949861;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UlHzfJXtrzaUnYHZJP++9Nus4Cp6qsxQufd2QktgFxw=;
	b=FuLt6vk7PQDwBAQ6mnYMoVlsG1WkVzyThxnCng7wZkVe+I2Rrci7n8OajoDS7NBOxFUF
	 RWTlsq10rIseZypq3cjajMQYj4a/LOXT8JGa6bTDAYSlX6qoPzVTKHXZuw6BkcJNxyvVC
	 t7Wg1zAlp+mqxyIbGg/41+qmsiPHvvK0wnPamwzP9H670B0PDJ1T+D18dC1lIb4gjmuM8
	 zjXjt20RPrSnOTdW3zb0QU2C6Pe96K2cOSp5frNKad1yhVrgr+UutzpwNlBkjrQDBd9jE
	 sNJ+94g6enlbokEp2GY+KQv83xdxlkV98ZqFKLbBQIbwsRz3bW42aEI4KhKq0XrZi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGKqbuNK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A61A606A31C;
	Sun, 29 Nov 2026 10:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGKqbuNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2123A1F000C1;
	Sun, 29 Nov 2026 10:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949861;
	bh=UlHzfJXtrzaUnYHZJP++9Nus4Cp6qsxQufd2QktgFxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JGKqbuNKNR6Vc+V7g1XsO3eeUWuAzufoP4VWAi0Kg/uF0zZ5KHLzwBNs5hg4/T+O9
	 1toNBEXrJ44v34k7ofT1aT7XW+wLQzUJ0daJADu/TFneYPO1zaBEu8ZVtRLV9k4kG+
	 U3Rfpsy5dlBJtgd+c3YJ8IouiEDdOivv+LmFyplruy5RHagUeTyrZb+80LXQqEDtVI
	 ORD512kvHD9TdiPyB0eVHVNimpCWrGDWanrbZsxsDuzEur6G+WakzzjElTS65eeE8y
	 +cjDVguWlPCIXVud7l0oxZD5TTTf/WntYSQtziST5jJuUtoY4kkmFpX9VYQ6X3/v1s
	 CSfLkG+uKJzcg==
Date: Sun, 29 Nov 2026 11:57:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: wyibo6109@gmail.com
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	linux-input@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: input: add OnePlus pogo-pin keyboard
Message-ID: <20261129-labradoodle-of-absolute-glee-d93f8c@quoll>
References: <20261128081835.366128-1-wyibo6109@gmail.com>
 <20261128081835.366128-2-wyibo6109@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261128081835.366128-2-wyibo6109@gmail.com>

On Sat, Nov 28, 2026 at 02:18:34AM -0600, wyibo6109@gmail.com wrote:
> From: Yibo Wang <wyibo6109@gmail.com>
> 
> Binding for the OnePlus Pad 3 Pro / Pad 4 and OPPO Pad 5 Pro pogo-pin
> smart keyboards, built around a Tinno keyboard MCU and attached to a
> tablet UART.  Describes the supply, TX-gate and wake GPIOs, with a
> MAINTAINERS entry.
> 
> The compatible names the tablet project the pogo port belongs to
> (caihong, erhai or iceland), which pins the keyboard generation and
> with it the protocol extensions the host may use: the 0x3A general
> sub-commands grew over time, from the caihong (sm8650 era) keyboards
> with neither wake notification nor backlight, through erhai (sm8750
> era, wake notification) to iceland (sm8850 era, keyboard backlight).
> 
> The keyboard is a fixed physical device, so the touchpad geometry and
> the product names are per-project constants and live in the driver.
> 
> The binding documentation was prepared with the assistance of an LLM;
> the technical content was reviewed, adjusted and validated by the
> author.

This goes to the changelog


> 
> Assisted-by: Z.ai:GLM-5.3

Drop

> Signed-off-by: Yibo Wang <wyibo6109@gmail.com>
> ---
>  .../bindings/input/oneplus,pogo-keyboard.yaml | 70 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 76 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml
> 
> diff --git a/Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml b/Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml
> new file mode 100644
> index 0000000000..e76e82ea6a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml
> @@ -0,0 +1,70 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# Copyright (c) 2026 Yibo Wang <wyibo6109@gmail.com>
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/input/oneplus,pogo-keyboard.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: OnePlus / OPPO Pad pogo-pin smart keyboard
> +
> +maintainers:
> +  - Yibo Wang <wyibo6109@gmail.com>
> +
> +description:
> +  The OnePlus Pad 3 Pro / Pad 4 and OPPO Pad 5 Pro pogo-pin smart
> +  keyboards, built around a Tinno keyboard MCU.  The keyboard is
> +  attached to a tablet UART and speaks a framed half-duplex protocol
> +  over a shared single wire; host transmission is gated onto the wire
> +  by a PMIC GPIO for the duration of a frame.  It provides a keyboard
> +  matrix, a touchpad and a keyboard backlight.
> +
> +allOf:
> +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +properties:
> +  compatible:
> +    description: |

Do not need '|' unless you need to preserve formatting.

> +      Names the tablet project the pogo port belongs to, which pins the
> +      keyboard generation and the protocol extensions the host may
> +      use: caihong (sm8650 era) supports neither the wake notification
> +      nor a backlight, erhai (sm8750 era) adds the wake notification,
> +      iceland (sm8850 era) adds the keyboard backlight.
> +    enum:
> +      - oneplus,caihong-pogo-keyboard
> +      - oneplus,erhai-pogo-keyboard
> +      - oneplus,iceland-pogo-keyboard
> +
> +  power-gpios:
> +    description:
> +      GPIO enabling the keyboard supply, held high while attached.

powerdown-gpios, I guess

> +    maxItems: 1
> +

Best regards,
Krzysztof

