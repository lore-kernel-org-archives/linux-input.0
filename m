Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614799;
	b=qEVo3PIiemHgNMdIxObE633LDdMIK1/ZlEJRGCDGk4pYNCbq1nNFKovUHmyaWKW54VyP
	 FrP5TBx0wgVKa4uMHu2XjXNMr46RaD2Bg6NAVNGE1fhbRpoSWBy1NCNwYwOwb4d/N02DG
	 QHXGRxEPmBxXor8K4KeU+kvfhCgfRs7x38Y6uwvUVpMhub42wvi4dCrpUUwugMEuRt+UW
	 KNaCZZrbKj7la37344zvdLOb0BW41zpBr528exkd7W1L70Klu+zvt6YtOoCZAewi9nvLo
	 0xApXHqEKgPdV4GfSz+meY8F8fWTgIOgb8W4SWFb/i3lfPK1YEUry9hrqR2IHZNujfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NMaCbBrj5vRJNodZwX/ZIseGICh7NaEtshCc7KxMqFI=;
	b=LkwPblq/r29NTo6HJoQu5EQi/LuZhDqEZ0c6qqZokvNLsBdYM6XpvV1a0R053Fpe4UYZ
	 3CxudGxi4FjVnql9wMLIFz4rNQLkBgMdWCbI/2K/rCsaUdO40AcSbRLojmfJF/C3IIBqG
	 wQnT4bTMqKC4uctpUDqNkt9N5iIbnC3XJmb6OvYKBQg28DP0/4LMh4CEsiS5Vzs8OTyKo
	 2orPQu5VnJB3ZP2SS68oNJVenn0PVz4KEClOYAA6294NYvS7KGVm6pl5JN4x8zPK1T8sz
	 vNj+geockZ/yGG7ZADWOzkBQ6MDczGgWvsu+Nnehc9s2OOsN3unSKlnjpSBQix7SYRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LN40Ct/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B94606A332;
	Mon,  7 Dec 2026 03:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN40Ct/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B131F00936;
	Mon,  7 Dec 2026 03:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614799;
	bh=NMaCbBrj5vRJNodZwX/ZIseGICh7NaEtshCc7KxMqFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LN40Ct/lQMBXpEt6ypFA4Sv3wT7S14r8jhYNPqJzm+eBa8XmTCVnn5+LFJitjiqWx
	 C4qmd9zAeVvpTszhUAeohUB611AWEk+SHRm7AtN2Rxo/T1DebYRGSaKA60HbWsL+BV
	 NeLWgJ1GL8rZx4utPg5Vpzm35XA8mGJTnd6vAfNb4vQ8QXvTelquFHRbxZcMFVwgJS
	 E9pMTNoTjo7kbdmQ+Ak1xo9Pnms3Uxzd8bSL4IEh2+thyko2KMIyTJRIjoDnNp8RCV
	 OlIMYw5+sraLUoD1764WA05AV40jF/iCLEeOlsWT8rt4p38nzg08yqPntMnbaUZdPV
	 3DPcE4o/hqUFQ==
Date: Mon, 7 Dec 2026 04:39:54 +0100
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
Subject: Re: [PATCH v9 01/10] dt-bindings: input: Add Qualcomm PMI8998 /
 PM660 haptics
Message-ID: <20261207-berserk-quartz-yak-caf5fd@quoll>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
 <20261207-qcom-pmi8998-haptics-v9-1-96f5d7ab4ee9@ixit.cz>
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
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-1-96f5d7ab4ee9@ixit.cz>

On Mon, Dec 07, 2026 at 12:12:52AM +0100, David Heidelberg wrote:
> +  qcom,drive-period-us:
> +    description:
> +      Drive period of each cycle (such as active brake cycles or waveform
> +      buffer samples) for an ERM actuator.
> +    default: 5715
> +    minimum: 5
> +    maximum: 20475
> +    multipleOf: 5
> +
> +  qcom,vmax-microvolt:
> +    description:
> +      Maximum drive voltage of the actuator.
> +    minimum: 116000
> +    maximum: 3596000
> +    multipleOf: 116000
> +
> +  qcom,lra-auto-res-mode:
> +    description:
> +      Detection mode of the auto resonance of the LRA.
> +      See include/dt-bindings/input/qcom,haptics.h for the available modes.

What is exactly the benefit of all these defines? Why these cannot be
strings?

> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum:
> +      - 0  # QCOM_LRA_AUTO_RES_MODE_QWD
> +      - 1  # QCOM_LRA_AUTO_RES_MODE_ZXD_EOP

This exactly should be a string... - qwd and zxd_eop

Same in other places.

> +
> +  qcom,lra-res-cal-period:
> +    description:
> +      Number of LRA cycles used to calibrate the resonance frequency during

period suggests 'us' unit, but you have cycles, so please name the
property respectively, e.g. qcom,lra-res-cal-period-cycles


> +      the auto resonance detection.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [4, 8, 16, 32, 64, 128, 256]
> +
> +  qcom,wave-shape:
> +    description:
> +      Shape of the waveform driven into the LRA actuator.
> +      See include/dt-bindings/input/qcom,haptics.h for the available shapes.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum:
> +      - 0  # QCOM_HAPTICS_WAVE_SHAPE_SINE
> +      - 1  # QCOM_HAPTICS_WAVE_SHAPE_SQUARE
> +
> +  qcom,lra-high-z:
> +    description:
> +      High impedance option applied to the LRA while the auto resonance
> +      detection runs. See include/dt-bindings/input/qcom,haptics.h for the
> +      available options.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [0, 1, 2, 3]

Best regards,
Krzysztof

