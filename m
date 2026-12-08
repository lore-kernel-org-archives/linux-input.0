Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697302;
	b=PJu/k/BSiMWv3E8yBKLESSzBvBuqQG9vCk/JiJu1JZ9yxaAbSK21Fwb8wXfYQxiUgyD8
	 pV02LsRawTsLFncaWB2YvYHQhEA/A9sSDOahuWq62san7qLkgz9IX0rbZqaeWggPt7KRM
	 E+7r3wpW9HE/OuyF8DPAgG99G6ULOKF8THSq2V+193NFk3SZ2Ilp7hz/4wURkdTBU8pyQ
	 gMIIE8YZ6lPcYpUtBqF1xNH7xKZkECnIJNz1yKNa2FRCQT7PC2FKdOeWVo+uSTG/H5Dsx
	 LxcuQ0CCzr9dzMpiqta4fHnA5Q191P24h8BUtU0bfnWvEUysRduxWA5luwi43iigvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697302;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=AhIuQwUvXK1QUlpr4IbWUMhDO8EpbtlqgKmzeQG1jq8=;
	b=fWTPoI+elbFtcn1HfhDUfAJ7JBene/vpY/S1lJKXlDl4WhJ/DfWyKDPfU0Y1bFM/SqJr
	 PzKOkN9PRYO05tqC/Iu0xMsWl9BeRKQ6yOjrKT1R0zNQjQVdVkGq+Iq0uqPDYkDAV58/c
	 G/Hilo7XJV/losz0hqiZKtHKRuN4E0Y8BeTPS9KJhG6pFdQgva3Fu+D2KlLAXRqZFUlHa
	 XJI1V75H5tNq+rHplzWPcafPUAjdQq7zpGN5gcF5XdJ3BWNuE7loQDFa6rGvciX89HTHG
	 ZtlVYQNHrp+PGDtC7P0XT4LEQ+qwx/h48AWTUPxyC1eiEvvE8BJuIR1VX2B1wVF2WYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tawheed.cc;
	spf=pass smtp.mailfrom=tawheed.cc;
	dkim=pass header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=cZpk0bUX;
	arc=none smtp.remote-ip=57.103.79.106
Received: from outbound.st.icloud.com (st-2005i-snip4-3.eps.apple.com [57.103.79.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAED606A32D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 02:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=cZpk0bUX
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPS id 2172D18001DB;
	Tue, 08 Dec 2026 02:34:56 +0000 (UTC)
X-ICL-RepId: 01a25381-1041-7e80-9f6c-31c8f73557d8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tawheed.cc; s=sig1; t=1796697300; x=1828233300; bh=AhIuQwUvXK1QUlpr4IbWUMhDO8EpbtlqgKmzeQG1jq8=; h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type:x-icloud-hme; b=cZpk0bUXdYr9ObAIiEbcE4drSVddisW41wMVOwJLQ3p0HTHp7U+g1nFcWBLp7k/FQvrt6qXxUPaDgaCYH1QORzxm3y7HKsSPC8AlwxDlRC4mat6qq68uAiEmraIMa8gLSKQ8KkmIXDnxakojwyPiclP1iaOUVX1o5MCBl7ZprTxpKMrUsJQTPXKGqjqnJwrbw4McdM0Ed9xexeoFkMkgKgsKZI0U+P4574Bxs/Xs2RYppkhelq6piuei/ji5e7KBLycG/EpnkCPxjIxMpxQLLMZRNdFh7LCkmp4pssoBRGJyiUtRWFtQ4gMH8VC9AJDrPIWxlwPI8SYwlKAtO0FE5A==
mail-alias-created-date: 1711150425226
Received: from [10.0.0.97] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPSA id 85D1E1800128;
	Tue, 08 Dec 2026 02:34:55 +0000 (UTC)
Message-ID: <d72cff38-cb07-4998-9592-0c4c8c3a5db4@tawheed.cc>
Date: Mon, 7 Dec 2026 21:34:54 -0500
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
From: Tawheed Makhdoomi <_@tawheed.cc>
Subject: Re: [RFC PATCH 1/3] dt-bindings: input: hid-over-spi: add the Surface
 Pro X touch digitizer
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
 Jingyuan Liang <jingyliang@chromium.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-input@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261112172641.407-1-_@tawheed.cc>
 <20261112172641.407-2-_@tawheed.cc>
 <2r51n495-9r07-po31-r450-20320713697n@xreary.bet>
Content-Language: en-US
In-Reply-To: <2r51n495-9r07-po31-r450-20320713697n@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxMCBTYWx0ZWRfX/OHBW0qUsXu7
 I6DomuKNlVhbRa+I2YYoT4vla+y7Sdcd5JfwZ0prsn0qn0BgVboF5VOavMph5YAfp9f7RaqAHtS
 6PJOT/4bD8rK2VUH1+ctG9vayf5L31pXuySNNVeBNwjceOY8jAZuMF/UWny2KhNtDtNmhQhgfo9
 7BNm77pFbjbSWf9tCX9XcEZjleQ2cyRAuWohOP0uNUdgd38BHFLk1e3iFhFf7LsuKHANDbOgvqK
 4M3MXorvDSGPeiRIEDMy7GYjhQMGqPSuo1MrOv3enZECKz0pwxGcvLVM73fco9EhrHHDexJsd0G
 muWbWH0T89ROgpUvP/RZSmkjqBGtntMQhE0rslct4BzofEPlnQrBChdfcGNdPQ=
X-Authority-Info-Out: v=2.4 cv=cuwOAF4i c=1 sm=1 tr=0 ts=6b176cd2
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=EYaFdmsEC1CjpenOt5ir:22 a=j0SCq3Ki0iMu3RwR6s3d:22 a=VwQbUJbxAAAA:8
 a=cm27Pg_UAAAA:8 a=jVy5K4fpK5ogUULgQw0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: xSV_HezgSSwh6FrYnVS5sIiJoVvMVTEx
X-Proofpoint-ORIG-GUID: xSV_HezgSSwh6FrYnVS5sIiJoVvMVTEx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxMCBTYWx0ZWRfX8g0rzh1PKfTu
 NJ01hH+4eI2aIvdXj5tFt+wM3HuLUfOAxziKzH8x6ztVCFN/dBUedIgh2NPrJVlEwapBYdJTYMb
 Vu0Iu1b/cpXn82JRNzyHVI9MQHJDh9o=
X-JNJ: AAAAAAABKjp7Vt5ov/12LDICIwTqSsgGcjMHoTAKaL6VcQYCPepbGsbTL8lN2r/d96SdJu
 Jgy5LeCpfZUExYDIf1eYbPkGvwKoWcynX4bvdJW00F6CYwdt+720bkPjYnWSoOijv1FkCS
 dAYoNUt/n2kRoFOL0jtFjzRQqcRp9OSQ/kQCdazt6hujOGruQtM7zVjSqb4rhp07L31mHN
 SlTBPpuPQH5SbOd4lHGdjE1CN2Jyp9EyoSpaiKDsKONPWH5U/EiM5j1LsCsVniCoTvqKs5
 9fosPAjhN+o1V/tAbMywdmq4/12i/XvVvWtjuOcBmDSCNkZwmT6j0c7rNVd84fSlESIkE7
 WuTpeu0StA96C1B5x6ye2vbZiE97QXHFUI0uz1PU0QCjl4wQy1eIT5NEJQanWSbmWzvwUf
 PInW+FA1s8qMy9NVqwnTPHg/bAWGCFE3bXAQElO1OjNI2NqCmjqhIzHvxUxBwuhKWwfhnZ
 c4x8UEsdDl88tt/8379Se7z4DWd98TjPvInJ11f0eJBdh4ci6ZjE3LaLyU/8IOvkHQ6BEs
 jLDC1w67Qd7JkdalJZrDoG+9q9Kmk4fe0ga8IPp9sQ9bwp4kf0xQGjtHOHwZHwcHSPr4w4
 +sjCFhrg+7wDoyV4/IrTOAB3PFVGbqfJDG0hTkKia+pgRNmN3LORjixeQ3AHoYYZJJ8/83
 ji6SNMh1ElszIYRiWCWQm6tPELmCGj1shc2fhaZOYJsm3bF+NiabNTrW8LZA4HjJ7kWjzb
 hsptEV3afMvWzdwxMj9Kjg4fOevHKQvJrB2xr7NFjT6wQXsfjPTFrxrdWnrWxqVDjHHyyp
 23IpP/MuSDy5pQfyoGPxq69vxrOnBziiEno5H4SZQJld5Ea6tKZsRo9kxQiU8kCRBWPrIt
 79JpgXBrTFEica79HAjVfFto9nTkU6yNrkZ/gk6pjjTF2FTgULU81Y7VezA/oH8OIwDktF
 Pw7+fjHjExruIw21+s67mVj3ndtoyJIuSO9chMpzGCrvfkbKWpA66z9O1CNHo+djOZjZca
 h3DLc92eyKsnimx9Hidzzznrddc9OAkL1AF0+mcYLlGK9Ub5ORt9tHrlvn4I6ylRVdl0e1
 T5pIERMTPCGFrsNC/hhtSby9uiA5sOhH38VeXCQQ//5HE9IRkSe0DlGZEZjmcz1ZN+Alcc
 eDvhthB2BHCU2X3AFTTwFh3Q8EJZOLaQult0piHYy9qJK/K4FXymq7/y0fe9CG9kLoxDEG
 MS8SbEwSIlL1tUPkbHogLNmAnjMTc2KqBKbW4IbgZSeMb/Lb/ytNYyzRCke1fAzuLZL/3I
 fMGrKNRPjU7nXj3qBI3cM1XWfcqqAIjK8sz6ZyJK0=

On Fri, 27 Nov 2026, Jiri Kosina wrote:
> Which tree is this patch based on, please? I don't have this file in my
> tree.

Hi Jiri,

Sorry, I should have said this in each patch, not only in the cover
letter: the series is based on the spi-hid series by Jingyuan Liang,
"[PATCH v7 00/11] Add spi-hid transport driver" [1], which adds
hid-over-spi.yaml. The base-commit in the cover letter (04fd628c5c27)
is v7 11/11.

So this can only go in after that series. I will rebase onto whichever
version of it you take and resend then.

[1] https://lore.kernel.org/r/20261024-send-upstream-v7-0-abad13174b43@chromium.org

Thanks,
Tawheed
