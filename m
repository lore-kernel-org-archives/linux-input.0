Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097483;
	b=om91LNdLu3mXBTuY0WU2ykOs7HZgmVYicEOVaIKV0GaYy9vurqlA1aENChlt7Fll3kB0
	 t9xWVfQ5h2kJIweSmSzU/pb/YhojIhLwxCFUXRXocOmYNlLtuDpDCJekDbjCU03hUnZ82
	 abjSFGBpiJ5aQL6ArCPxev+Zlu9XuNEFfOrGlsUBsXjafMyUlfTteXI2riopY1EUwsLGJ
	 vcpu0GmZUohHK9dmlEPadZp8grFCrRPd9yKACKMlV47L0agIoMeiAL4mm5UhyiLmaXXg2
	 dajd1ItKP2J1rNJJ2UfV3p7Fn8UuztQxqsMY318qyLD+Dny3Do0Ztc54yVvXkvyWE9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097483;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=m02ndyUF5blpiBaKxjOs0cmwRFR8Z1yBPBZTtJ8CRRY=;
	b=lAkcTWjRXQjAtQ6XPCQDdWWMrgjh0vxyzMt4CbFtw2qdOJaTkq/+f2w3ZdNgKRXltyqz
	 /YVTu45nQEn/YUSnCk9ed3LPozSzSHATtDdUNQ+I21VS58lrr0SkHKKgdd8SOnELwZ+oT
	 my22nHNuCsVnTqrSHB1cgtKdza/CGcJ6AA9/p77cSHnSCd3zV9EMRkF62AK0aHG0pVXMY
	 FPhft8vOblAnx20S6uAX6AvzF4sWhaGhfz+xX96Eg7jgInPlgAr1T66srrsmMlApDmR+Q
	 EwYzJFf4tVky/YXi+bam6QHDhiDNvkmq61FnNnRBDnk4s6XhNptx2EH3THbJncfmNMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD74TTOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76E4606A31A;
	Tue,  1 Dec 2026 03:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD74TTOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAD6D1F00893;
	Tue,  1 Dec 2026 03:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796097483;
	bh=m02ndyUF5blpiBaKxjOs0cmwRFR8Z1yBPBZTtJ8CRRY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DD74TTOMuyDFMETYPA/irSpqN2MtanHAX7Vm95cWmnOHkfFuofkTS9IReIYmsmhg8
	 h6Gr5AaB+lBRls8XnG+0HvVTUa/akWNqJvMydRFI/2/4FO2bbtjdpQ3zzC2Wc6zzno
	 tooPOXCOWj4BAX5Nvu5dL861M3ys3jH+krN0mgpkssS4WJuGm0ppDuqJUmwG14+Lgk
	 zf/akWFY1dB0OOwKM9XkyXlJpFE4hZ/dTLSDDAuaS5xMbNDqxobHuvSr2vWnejiuAw
	 aXnJkapOU29zL3KEb22PRaIQ2A8n5w9BVDxH1XhS9BF132Uhlb1LGMdGesJdeGj3VW
	 j6Yk1nvOh+Mnw==
Message-ID: <cb2c3f10-6073-4b3b-99d6-fe6118695dcd@kernel.org>
Date: Tue, 1 Dec 2026 04:57:58 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/2] dt-bindings: input: add OnePlus pogo-pin keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: wyibo6109@gmail.com, linux-input@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128081835.366128-1-wyibo6109@gmail.com>
 <20261128081835.366128-2-wyibo6109@gmail.com>
 <20261129-labradoodle-of-absolute-glee-d93f8c@quoll>
 <aw3Wy0B5m1J0Fje7@google.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <aw3Wy0B5m1J0Fje7@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30/11/2026 21:05, Dmitry Torokhov wrote:
> On Sun, Nov 29, 2026 at 11:57:37AM +0100, Krzysztof Kozlowski wrote:
>>> +      Names the tablet project the pogo port belongs to, which pins the
>>> +      keyboard generation and the protocol extensions the host may
>>> +      use: caihong (sm8650 era) supports neither the wake notification
>>> +      nor a backlight, erhai (sm8750 era) adds the wake notification,
>>> +      iceland (sm8850 era) adds the keyboard backlight.
>>> +    enum:
>>> +      - oneplus,caihong-pogo-keyboard
>>> +      - oneplus,erhai-pogo-keyboard
>>> +      - oneplus,iceland-pogo-keyboard
>>> +
>>> +  power-gpios:
>>> +    description:
>>> +      GPIO enabling the keyboard supply, held high while attached.
>>
>> powerdown-gpios, I guess
> 
> Should it be a supply instead of GPIO? And then use "regulator-gpio".

Indeed, wording is quite confusing. I assumed this is some internal
XPWRDN pin, but supply suggests, well, supply.

Best regards,
Krzysztof
