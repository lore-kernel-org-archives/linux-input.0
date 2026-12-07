Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614884;
	b=yEhwah94okXNYIpICB57qVTiETlZ0Egtp951lEVOLt+FAYMZEjhcISokKsMCLO+9Ex9P
	 9Xp6+d528746uG0CHFqYdJgiuGb++xQ69bRXiztqFx/noDvpH4bA54mkSu1pLjtdXxVYk
	 9DAHRZOZO/z3iQoKuQjkGCPwPczFM5dQjVXlycwRXVQAvc7wsacLfFH5TdhhjEmb92o4i
	 Px+JHd8VDEepADrscdKdAoLmSbfrLI3Y6HgdE1nS/Aon3d80u5AlXR3op68P1V9z9kOuI
	 kHxomu088XU55JbaOotgZo8VrKH2grlt2wMRC/FZ/cU3XtaGAGIJNXTYk65wRsO2nMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614884;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z21B7AjLdK4YCctb3rq4xzbWJUytEr9uxOxRXtMai2k=;
	b=UR05P50qeSjt2oPAyPJDibhFndKp6vx4evAYHNVbaMRpjC60Z0RPG+hIDmPWXXC+V3yg
	 9OeS3sKvZB9TRpggxMndfj/PXEGbNzKneahDV//Qj2qTVCOT2OicxGsajUX6MxR8rnsc5
	 t5nG0oqU1LQ0tD9pRTR/g2Qo3OY31zC0JNv3la8nVCcM+DwAGDQIhN48E769IiIzcfsuA
	 Fj4IBrOpPo//OGIc5VBETk06dY/zJ7FTFHnxxcI9vhQJzqyzzmb1QWTGor0P3oIcovrmD
	 tJV5P8XSFO0pdB2bxtgJe/BzHobds+NeDvFY+/cZ3TFXHMAt1/C+PTKFOZPWNH3KsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA5dfy2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE96606A31D;
	Mon,  7 Dec 2026 03:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA5dfy2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8191E1F00936;
	Mon,  7 Dec 2026 03:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614884;
	bh=z21B7AjLdK4YCctb3rq4xzbWJUytEr9uxOxRXtMai2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZA5dfy2jJy5YskQdkHZP3hejpNmiMmTwdL8QKVtLW56cMz7JYHg27qaNkBki06pNI
	 4ZD2Kd0FHicVbh/t0dcAsTfbkmTjDZMe4Fy7E3TXgXuQhiUMskoNUZkNCkqkLuvs3F
	 0pAxmB84/Vzh95QGqurqSivwMUlnSc7yIq6IkU/tFw9nu9HkiII1CDDTnBQwxgY53g
	 6v6dicoRnZhIVy6n1da/w/6CsKeDoqZ5/cmkGwu+U5bCVNgge3JMzZ59Y7SmsZUrsr
	 GCKVX4o8Dg4eKlL8HJTyZQKs8UKe/ChQ1uuVpOSikyzrVSdaanEBtDeEjMs5HFTuIm
	 jgc5zK5KQQU8Q==
Date: Mon, 7 Dec 2026 04:41:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org, 
	Andrey Derkach <gabin278@gmail.com>, Alexey Minnekhanov <alexeymin@minlexx.ru>
Subject: Re: [PATCH v9 02/10] dt-bindings: mfd: qcom,spmi-pmic: Allow the
 PMI8998 haptics child node
Message-ID: <20261207-proud-valiant-mamba-12ef61@quoll>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
 <20261207-qcom-pmi8998-haptics-v9-2-96f5d7ab4ee9@ixit.cz>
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
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-2-96f5d7ab4ee9@ixit.cz>

On Mon, Dec 07, 2026 at 12:12:53AM +0100, David Heidelberg wrote:
> The haptics child node currently validates only against the
> qcom,spmi-haptics schema. Let it also match qcom,pmi8998-haptics.yaml,
> which describes the older haptics module in PMI8998 with a different
> register layout.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>

Probably the Same comment as before - this depends on the previous patch
so your cover letter, or better this changelog, must clearly state that.

> ---
>  Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
> index 7a889d8883835..3ed0e69e43ad2 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
> @@ -166,17 +166,19 @@ patternProperties:
>        - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
>  
>    "gpio@[0-9a-f]+$":
>      type: object
>      $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#
>  
>    "^haptics@[0-9a-f]+$":
>      type: object
> -    $ref: /schemas/input/qcom,spmi-haptics.yaml#
> +    oneOf:
> +      - $ref: /schemas/input/qcom,pmi8998-haptics.yaml#
> +      - $ref: /schemas/input/qcom,spmi-haptics.yaml#

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

