Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460933;
	b=gLUtVW2VMk/EgU3Y0rjVbthcZvE7+4wWflVwcZHMIYGXEyz/XATvrbgCuQHb+c1g8VmL
	 NBlCCmlMs+Vq+xgCJawAcWQHIqbFeLofUnRmuqfW+1BgfoLIOvVk2xwiBjtRUxxVxqdPI
	 uiEc8S5d/64XfK1/2hHtkAAVmT/iP3w5FhUoMWa1TY7iL/glIBG2IKQh+f4zGsbuDEmDs
	 XAJF4ZJzhg2OuOT2uF3lrQTz9ctT4h8wj/zqduvelVifF++Brj+Yt5CuWnqhBV6i6wqc+
	 wJVzKwGkENzJnek9XDTEkt43XVzVsunhQ+Hwmz+zZR6HqKXluPqgB5oYu8fJPd5+Hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460933;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 Message-ID:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=BDJ9jbJWjc3yyKVUMhGgojgBibIhyMHnJEJ9+87NbyY=;
	b=GHl06Tc42EieI+pJF+xg+4co7+QzEJC7Qc+UkWG05InooPRgYWOYAYaYFU+d4TztfxG5
	 3vLNqlK8ae9KB0xce+nmhnOHiiiBZvsVF/AwuBCEBlldtSLERRxWKzxnopXRwO119lprb
	 Myx1u7Mf3UecszTGWetnUSFpAqaOMpvv6hY5C3wVbVWpx9ayCiZiW5iuZShwyvqdK0y7s
	 WgCoXQGqzuxY82R6vMsxBOroGju7hWzk28hqbq3PFnQgvg+13e7FC98KSjaFPA/CwTW1h
	 Tv0Sv4XmhYUu1QDFfotVHxwdW/7I3mD1dWM8rXM0TT7EIdmR2ckPaTbxZ+AM4nRq8QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=pquWTcM8;
	arc=none smtp.remote-ip=57.103.87.223
Received: from outbound.qs.icloud.com (qs-2002j-snip4-2.eps.apple.com [57.103.87.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A3A606A682
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 12:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A3A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=pquWTcM8
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-20-percent-0 (Postfix) with ESMTPS id B59B0300018E;
	Mon, 28 Dec 2026 12:28:50 +0000 (UTC)
X-ICL-RepId: 01a2bc9f-fa70-71b9-826f-686490f334c8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798460931; x=1829996931; bh=BDJ9jbJWjc3yyKVUMhGgojgBibIhyMHnJEJ9+87NbyY=; h=From:To:Subject:Content-Type:MIME-Version:Message-ID:x-icloud-hme; b=pquWTcM8bdQQn2XWhzFEJYvm+9UkDAEARICQ246Wlm4AM/xC9m6Vhfd9LW6RZtNk33xc7Yl3akGIvD1R/SbM6aDomRmATBjJ3dy5vH7WkOskmXdlTkniMBycdIrzd2Yci1ZVNtMjDUdyqi1aeSmj4mMZGL+q7b2TZFa9VgnTwxOBGvAb5vXsSbp+XqICGjwicd/f3Uc5RluXFXZPnGT3/izriTOta9MJSW47m/QPF2zg+92dRZwVWoccK8f/ay1CeMO153Yfz1ZHI4Al/Xztp88WUSeuFNFwKoIdaUBYPCjNWuI/yxL+YU8PVpjs+pP0Wg3Zx7MJrrhpXqHdQD/OGA==
mail-alias-created-date: 1729973774170
Received: from [192.168.29.197] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-20-percent-0 (Postfix) with ESMTPSA id BDEB93000176;
	Mon, 28 Dec 2026 12:28:48 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: i2c-hid: add ELAN2514 quirk and salvage misaligned
 input reports
In-Reply-To: <20261228113017.14200-1-me@ciderboi.xyz>
References: <20261228113017.14200-1-me@ciderboi.xyz>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <4jttmc8pg0-1@st43p00im-qukt15041502.me.com>
X-Authority-Info-Out: v=2.4 cv=afH0Dhot c=1 sm=1 tr=0 ts=6b325602
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=HpEJnUlJZJkA:10 a=DBwwDor5xuMA:10
 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=naHazLMSqiqd9ZDNLDGz:22
 a=4wYpdvOSyjFJ1PEFAZsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0OCBTYWx0ZWRfX6xqM0d/dTskZ
 UtJ+7tgl7zWwwJ4J57Sa1FEzWj7Cd0lP3gqH1E4ySesep84Rxa5EZjcu0E3BbG/95g/GZlErD6y
 Gh42LXWBrU2+94A3Hfhm0B4G+q+mRh8=
X-Proofpoint-ORIG-GUID: 9o8BvOo8RMJ_zZ6AfPdYsO3F1y5laYW0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0OCBTYWx0ZWRfX18Q1nj/fMtiG
 CrDVMROh+H4749upHwa6mrUZpQtgQHwhJK/UuHsF625wfe2jbCWl8I2Sy2ULe5tojNFELISopRN
 xmVz4zjbsgQBO2OS102jn+IP3wJTlXFqPXLiyDsVy+yMmAqaUlM6dwOLPI9ugqLp2NIt34xm4KS
 WX7jdn9J2EqfJ2U9O1nDmh4/nqZuLLKqMFS6Kk1lFZCU8766ByHD8gbGb2x/Ou5FC86IAjvhgNJ
 DrzWwwxcP8MAhemdM9o7gq+jr2KLxNpYHpfTkjzFEEhI1SH2HvzAXfn9Zvw+MwFw3/AzBHCaOtB
 BQwnwL/TJ7YCkP1vsc4a6NvjqMV4PAR1BJQGH7oMV16j4zYyqo1p1Old+PQTwY=
X-Proofpoint-GUID: 9o8BvOo8RMJ_zZ6AfPdYsO3F1y5laYW0
X-JNJ: AAAAAAABx4dyOiRAptQfAefvQQuLm3uKtl95dq+VXO4O6cRo628DkwoDILQbj2SKZr7+5U
 Sw8Zy27eKqGWPRym4E0IaZbSEwzGxB5EPH08CHQU4mazUD/M3x2Rsp+UYvV8O1AMJ9WfCo
 DrlnlxzW7BV5KsWqxRlDhMekFjmQThyRdLR359KE73jWghacPM6smwH8F4sGIaBEDq4zxT
 ycjEHStL1jm9BKle1auEnPnBgpUwvnjZsedF42xLv4Y9McT1v2+CfUyP+NszevOfp53f7l
 WW2RIgkAJoiRHqRcD5se/jeLW4XG3+EPIujNTTbI60wUiYobAic7WrcVpEGJUI8JNDg4KT
 rGduZc5h4STXT0u7OCfCpbkzQSa+0rfP+OgVIarO4qWi7euSP0Yk7ZhmOQbuOGAEbX3xAu
 hA0mUTghvKJoFSNjTxNF2k4CsXDpf5ikIap417W/4lMhQpg9cprshzKRPsJnO09OFvxYMJ
 S9Sjn/npIDRbj7USXxlqpjnV2DSZARy164aNOPZsb3Xep4S0CAPVjUvHqZo2Q7r5w67ZJG
 /jEF1gssAMF4tSL2EA7xnS4Pv1Ko5Z2QCBpexrU4epbmP/u26CRoUIk06YOHbJ+5c7hy4G
 DodlS8PGsbu6nSKQG3YzhPZvG3TwlFDylNdMQsL4thZPVSax9PCYAPD9VHFzINUq4acWTd
 GbHcHh/XA0nnoPUOxIDl4dU19MUG3oAUZ+XPhDXZ5AaP51Wdgw3MXRLTlsmS5vR0q4D3+R
 yhZaORSpfWB3PEdQbsiTsvhR/r2aBKn6pZ83hZ//lthfOacNcTib6LFDVXneOUi2mojR0/
 H8ancjV1iWGA2epuX+bp7m4AEO6A80hQUqNxvQSua9NGyJ2R9zzOzD0bb1RL3Xg7CokM3D
 RMSBBcRNpm7UnPJa3rko3BquVxB98GXtOcWS5wZpyYk+tX5G36M5Q82KiVJrywwzJam/m+
 iWRwg3DPBEemiwlKOFb7+QNggoAy8tVfE/nOe3sC6Ao7x3IDU/F2sEUfZauvo+VlzVjL6o
 HmmeLyoQVRr/JokiFowS3G14t8hmi3y4bMQ+UO/oi7J4eShW39cEvFlr10qyb89MkU9Xxz
 afqPK/PNl1lrH3Eb61667MDT0w551opTLmEJOePvvXMJQXyB6RD0ty1Sv9g9Xk/GeT4SAx
 PS3hLVBj95zvhkN1SS2F7suXgic8GxBFpcBgtnZhQuv4Rk1LQoGZkZPSX4BEqFcMWrdytl
 Vts=

Thanks for the review.

Looking at this, the misaligned 0xffff / 0xff-prefixed reports on these
ELAN2514 systems are a symptom of the HP OmniBook touchscreen IRQ
routing bug fixed by commit ebe5e0101995 ("HID: i2c-hid-acpi: restore
touchscreen IRQ routing on HP OmniBook Flip laptops") in v7.4. With
that fix the shifted frames no longer occur, so the salvage workaround
in this patch is not needed.

Please consider this patch withdrawn.

Thanks,
Nitya Naman
