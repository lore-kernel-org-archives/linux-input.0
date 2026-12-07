Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641272;
	b=nthj65+SU9dxVuDdqdz+GMns8TkyTGghQ5LLFWcWfIRz+7bOxnayBkX2Tv92c7gt1ld9
	 DARPWFxeTIXjiXtLO0MZdiCZSWCCOaMd9vsePunlcJTfXVn4TvTL8QwrfdCPKmEMbMV+O
	 QEYD6jrw8gDBJixqNHDhmBYND7wfJBswTAIK1GToOI0E+DmkDJPWTWYdo8vQMoW5Oi0s1
	 2IPI7ExZa0vFBDFfIzeX5EibgrFtiIsanCQaBjUJOggknGFutlRL94/UpWgWPHeXI1W1J
	 +DVGBDUfu8OTrld4GqOz7Y1MqO+G7OEf06029ch/retg5Av1iRZnaTd1hGE0O2FgKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/IfEJKJRy/oY5pGK9udfEQU0210EcNSqYlunAF8eb4s=;
	b=bLLDnBVK8I+e6rWl40q3cK6TY+cczPyKuEgxaj3lpxsRnTVs/Ae/R/ssKQ7wGL4Z2/Jo
	 wuYjX7HyhIjfxJS01OpRxBpo53w+Izn4rWUra7IBiX3sAyyeCqrG1CNqkfdK0vp7r7WCV
	 oV0ub9KJAL30tKiHacI+1szHVSihYKGENwRwJzalOOaBW/Rj1LVfI0dHGomGJUZSftLNJ
	 DFSJctMyNbjejqI96MYDxPrLqhLyiKQjW7oJgzOHPXofI6wM4raXxeBe4vvp7bx2LUM/O
	 Ij+v58TcPBomYJhYWQVNJfsMgmWuIZP/B0lccBku3aZgf8Fo41rNGQeFQ3OJnKeSocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=runbox.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=dbkXyqqF;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D22606A31D;
	Mon,  7 Dec 2026 11:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=runbox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=dbkXyqqF
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <marco.mattiolo@runbox.com>)
	id 1xaWSr-00CIOk-Uo; Mon, 07 Dec 2026 12:01:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References
	:Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=/IfEJKJRy/oY5pGK9udfEQU0210EcNSqYlunAF8eb4s=; b=dbkXyqqFUzq72wDcOG2KIV/Fj9
	wLz40HXiCTf2PBk9P6n8COUHDFtR9WtzZr1iQaFVSbwu6fdFh1/sNo5O8T0gYyGyBD8xib3YBBfeo
	FJQIQehd4pUFgLX7Oi44KMl3C7z9llSLknLrhQfFfhxJNog9bsCgZycWGvHhCHOodpUd1HPyJbLAh
	REipmZTKxNUZPlvcg6cvra/IFha6/rnRaTZzfwFym4IZCHwo0qY7nJaIs2EIR8p0B3m79kkDCem4D
	Lea1uMMdOUUZOOL9/w2lI6FoTdQOaUFSEWcOmfiykYShUp0s7Cs0f4h6YdpeOrcHIHFxJylBtpfcH
	C8qFMgHw==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <marco.mattiolo@runbox.com>)
	id 1xaWSp-0001lH-I5; Mon, 07 Dec 2026 12:01:00 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1574187)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xaWSZ-00BWBB-D5;
	Mon, 07 Dec 2026 12:00:43 +0100
Message-ID: <0f87ea75-5901-42b0-a4e1-2dff236835e7@runbox.com>
Date: Mon, 7 Dec 2026 12:00:36 +0100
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
From: Marco Mattiolo <marco.mattiolo@runbox.com>
Subject: Re: [PATCH 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
 <axNsBVyU9JV0I6I3@google.com>
Content-Language: it-IT
In-Reply-To: <axNsBVyU9JV0I6I3@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

Il 05/12/26 2:44 AM, Dmitry Torokhov ha scritto:
> Hi Marco,
>
> On Fri, Dec 04, 2026 at 11:13:12PM +0100, Marco Mattiolo via B4 Relay wrote:
>> From: Marco Mattiolo <marco.mattiolo@runbox.com>
>>
>> Pixel 3 XL (google-crosshatch) features this touchscreen using reset and
>> mode-switch GPIO pins.
>>
>> Suggested-by: David Heidelberg <david@ixit.cz>
>> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
>> ---
>>  .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
>> index 1ffd17af3c53..6f9af51d8461 100644
>> --- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
>> +++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
>> @@ -25,6 +25,16 @@ properties:
>>    avdd-supply: true
>>    vdd-supply: true
>>  
>> +  reset-gpios:
>> +    description: Reset GPIO (active-low)
>> +    maxItems: 1
>> +
>> +  mode-switch-gpios:
>> +    description:
>> +      Selects the I2C bus master on boards that share the touch bus between
>> +      the AP and the SLPI sensor DSP. Asserted gives the bus to the AP.
>> +    maxItems: 1
> Does this really belong to the touch controller binding? This seems a
> board quirk, completely independent from the touch controller.
>
> Maybe pinctrl can be leveraged here somehow?
>
> Thanks.

This is likely a bad wording on my side for describing the mode-switch-gpios property, thank you for pointing

it out.

It should be better described as "Optional switch between touchscreen SLPI and AP mode." like David did in 

https://lore.kernel.org/all/20260907-stmfts5-v7-2-4a53381cd038@ixit.cz/


We based this work on the assumption the touchscreen of the crosshatch (Google Pixel 3 XL) to behave similarly

to the blueline one (Google Pixel 3), as the former is the bigger variant of the latter, therefore their

only differences are panel, touchscreen and battery capacity. Indeed, touchscreens are controlled similarly,

as we verified on respective devices.


Would such a rephrase of the property description be ok?

Kind regards

Marco

