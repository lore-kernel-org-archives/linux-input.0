Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315015;
	b=zHMSkG+fKbvBqWasyS4i9JmM9yAv6a0gTigrC6aKM58stTziTPFc5R0DrZaLevcFMRJ0
	 Slut38iKFZMdT8a4fnpfZPnxqQCyXlYOOdkgld0D3ZG1XYnCqLGED9yk6Vh6FkBvhds+E
	 1vJUNuOVcJUI3xHG/LgF24Iol9+RLyCp5S6Kkys9Kt8GwBJvdroXYKuBnUcWMe51GQPbb
	 /IitPQCobwlt8SXAQJ2bF4iPhevG8YkuIU5PplEa1vT8Xw4M+VSgKK7yrXetRd77D6Vcq
	 OujtQWimB4d6nwuc/P1oyu9cJNtplbSB3pRgW1WmrQAu9la97Hnff4uTdfoFuM2Wr1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:CC:
	 Subject:User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HDQDO6tCgOEoRlAdGE18+XWDvdioITzh2FFKdcV3nFY=;
	b=CmOkduCQKR92I9agwfV5J8eEfsbEHRLQTYoNcGgnjoqrOWYCPz5aP4y6clVBRcjsJe19
	 AI68v2lClLZfH1RCdrMpeQCeeW8qZ1HarIXNiMJkT8Up8qqZdfLV5LvFsKMoylmTKgeMS
	 UG7/VhSVNp3Z7UAIlO+/pKmnIl7btpdk3jocrrfTj6kj/OYLArqe1tXgOlCJYWNNsUP0O
	 KYSGBLs4hs6kXhAS7fyyXIWV3BCpGTzg2BHulJgvjRbtPmrxvyUaqTtB6jIUFrh7k2q0X
	 doBjdBSJBunFjdzTAB58FPIUmAUUKo9y59QmEWtuFQeIBFX0IMS2CSOLCMW8Hybc6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGtYFnBj;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3C6606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 19:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGtYFnBj
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9543c361cb3so517297785a.3
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 11:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315014; x=1798919814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HDQDO6tCgOEoRlAdGE18+XWDvdioITzh2FFKdcV3nFY=;
        b=IGtYFnBj8iGkeBSOck/ch/DW7qLyhv579RrxEKpyEX77rHCxbQ+5iXn4fNbn2suGVL
         Gds1gahcFiaW2R90ZCoYmI55YLi1IbHvj69R9RLpGmcGgC5i0njzhkJB/Bz6OQ8gUiLh
         f7lK7SzTpIyp5HcSPyCmsH8d2xXb/YiBk6/RQ2FxhQ048tpFKjQDRPk0YsbDUXmGT25w
         L6vnqAXNv1/xsGMGrDQ5+WFqZ5DBMWa6dHM+twJDqQTNo1gmZD8SbJFg9Tn/jqDQ5PNU
         23IV+lIVeOpGSTCj+Ecqzmaoqa2RNM4T08YtDOWXBGzr6HgU7ZM+1EQbP3E7jFZF63e+
         Wtbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315014; x=1798919814;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDQDO6tCgOEoRlAdGE18+XWDvdioITzh2FFKdcV3nFY=;
        b=1sUdUbZdfHUI22wdJWzsux3eaNTtunVGH3g8HpLULz12TysdElC5zMjpsuywTFTV85
         hzt56iWQiDUEU3m8i52MTcAb1WXWRXCMvesvj7CDxlhy5lD8RI0KozJoSie6KjEIb13y
         Ab9VWpyex8hGZ/69vMuAMKL2tAZM56B3lW6bm+k8xZfagCjALz/cvkBH/nE6TGQtEvND
         Ra0Dj0u71e1k5Tgu+YEvmax5NXusBqtuh/y21LD8OaF/9t0waPRFSduxyTGcXl9KeZra
         Mbx2iv0mZnNNcWPLZqmvbvixkV9pFsZauyhmxO61Edl02XDKBtLMLfc1gM6lnD0O7vr/
         TJMQ==
X-Gm-Message-State: AB4q+uGM51Ifp4thswGV2zaMGhy2XIowBqywb4NgNdqEjH7jfjmwUuiN
	fDF6b/GRakCHIhGkLPu5olAyFpCd0VeSwcgFUDlnlQaslX5cdUXyFoVlsx54wX+C
X-Gm-Gg: AZFdTZeRnf/3Rt/oImmQRPIJtJHJv42w300Xu1YhY/JHvWL5DgO/NISVVbPMyyn7cbF
	gE59I7duK2aAwNaN2yRp5qR4uTDCTKAVE7JKiLzVIqPTBlYoXFt9AEoUrgYofdUCO1ZSryB2ebO
	f1guCNCAoiB6CzfRTkZajACeYuBbW/PfIO7z0NAjG1D5V0ldOWC1v1srNB+UxYeigVjk/NVhjIf
	5INy+DBauU676Vtve8TPREKSFeLJo5AdRI30SjnT6keJwuK2cWcmWO9DGC/DstvyKMDxSOo9KrW
	m68ZQlHgY1KR8UF7FUc7ASiPJfOIl0Ak4s2ojGRFnj/5Ma/Po9cSQAYw2eAXcpzgd0ia5/hvDSZ
	5wAMXP7+qTdmlXPOTrjlosn1hEK8qQTFR73DdXr/luD3US2YoadkU1zDo/RxNxCzdQpOwwqFEES
	nkWGBvk1L/brtkmk/WoFaPT9EVbvqz3CxeUh9mZOJwWkSD7cvlo5umNhNO2/8Dg214FDEGgQoXC
	9CUByHOAgATahYNyNTBdRWm/4WXN3LgUUsg5F74ziwYY2HoWYnwOtAtqpozGk5a3Lei6gDM4EbB
	nGQvOVqlzb3jFOaESVvvd07rq4qpfBn/sYXEaOvExKPNPGPngQX111INg2jQ/DKbo68Qp2xMs3X
	XRnu3ZJF5EwkU+hzPxYRr6sQAlHA9UOvUI2PvBO1Ul1rzTsIX5SgJwr3MJ/lm6X+d8w==
X-Received: by 2002:a05:620a:4004:b0:949:727a:44e8 with SMTP id af79cd13be357-9562c5d1e59mr2936055785a.35.1798315014357;
        Sat, 26 Dec 2026 11:56:54 -0800 (PST)
Received: from ehlo.thunderbird.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1729897985a.14.2026.12.26.11.56.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 11:56:53 -0800 (PST)
Date: Sat, 26 Dec 2026 11:56:53 -0800
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Aryan Sinha <sinha.aryan03@gmail.com>, jikos@kernel.org, bentiss@kernel.org
CC: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hid-msi: Use str_true_false() helper
User-Agent: Thunderbird for Android
In-Reply-To: <20261226172347.4747-1-sinha.aryan03@gmail.com>
References: <20261012154537.42113-1-sinha.aryan03@gmail.com> <20261226172347.4747-1-sinha.aryan03@gmail.com>
Message-ID: <C4A4BA76-6EA5-43FC-9CAC-621FB8B3AA9B@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 26, 2026 9:23:27 AM PST, Aryan Sinha <sinha=2Earyan03@gmail=2Ec=
om> wrote:
>Hi Derek, Jiri, Benjamin,
>
>Gentle ping on this small cleanup=2E By mistake I had sent the same patch=
 again
>on 16th October, please ignore that one and check this one only=2E
>
>It is still applying fine on next-20261221=2E Derek, I saw your v5 series=
 is
>also changing this file, so if you want I can rebase it on top of that on=
ce
>it is merged=2E

Hi Aryan,

I'll be submitting a v6, shooting for Monday=2E Once that is up on LKML fe=
el free to rebase on top of that=2E

Thanks,
Derek

>Thanks,
>Aryan

