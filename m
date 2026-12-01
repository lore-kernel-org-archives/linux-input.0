Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162643;
	b=bLVNKd5Al5EZ3K8SGf+AZ44p0HKBqQ8kmJprs7iCeMrLr4km4UT5c4f//VP0kQqQ9P7U
	 VeRTKDm76sRnUwyFMn3axrpw8oet/eIEmjETE3FxYICavs1n05wU9h5ADt6/KMYSnLwiT
	 XWBIq+t8299uYYr32zR3cCCed+ImqYL4JCWoL7/MKqj5TVETYfTuohnHU9oivPSWdkVUl
	 5bGfZK+iQy2mBBM8erMIfstOwwCnP0k7vdzqU6o3vESmdFWRZ8sCf5S3O7UG8IeCjPKBE
	 Nmb43DW32oAg3OTDx7Ujs4FXXFOAGP4K1TwzE/2Y53ZZnjo5xEntsB9whvVpsPJnYKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
	b=0ezBAM4GB339ODx83mzmQ1VeYXQpNMfDn8Xfv/OLtgx2+yQ1TBaqv2AQvB1FpS3VAFYF
	 0DCUxGLqvF2YQ/9UNKyRL5CmZ4rQQJ0lStyK20fqW2THlFkvFxpCrIOqteAdLjk7nkipZ
	 E/fLznrh2MJRVGGGpzqW2RerdqOP7Qsd8CrJ+8uNgN8u/8eBreo36zP4BjmJ70GEWX/qG
	 TUvhdeC+Eq3gihwbWmcI56OtM+TaaQUltLPtTks+50SZKvfEsDNfkXmf+8KGt09zc671q
	 BUtNziBEs91BV++r7Qc+kigX2HBA5uTth3COJZlGWc+3D104UUovUMqcrR8RXDM+sBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ogevcgt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BFF606A322
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 22:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BFF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ogevcgt1
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so5848732c88.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 14:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162642; cv=none;
        d=google.com; s=arc-20260327;
        b=JYbW702HSvbJcYtkI9GJYJFJD4OtJnz2/5M+8bo/e22AnnFd1/NGviShoRz1OaS5Wm
         SP2ASeCOphSzPA9EokRa3vjZTXoqaZvmrW/vH2YN6UgQaF7EapkybJV8AxpSJWZCeFiP
         kNdQEIaanJZISffSIkRDSkuENY7KHIYR76poONDuCRHznLAzWCw5T4GzyKeRw9ncZTj4
         +5TXefXtHaeDJjaXut3qUQhltkVH1fBxtBGWBbsAKCwn59GpVh0j+ot17b+5S/p4fSgn
         QpLNerDkBZlwDaJ5ZrI9NbBSaCInpIB36irYV7XwwccW+LY8Ohw1Ekdh9+8PIhq4fmqa
         l+Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        fh=RfYvtRfZI6/3mOD5UH+4krTRJgIncAbYDuHL9MgED2o=;
        b=i94a+kZmrs6MIYPNsEmK87ukNIV3CuEQo5+5QogDNsUR6yxZ+Vl4mftSOt79jFfYnF
         mwFGVJPC+DZeZkl3XuFW7MYK4bs7svgAubTF/esE5p8FyviOWEnfKEhRUENRPA4wjidt
         23YTnFRYefymlZBUbvH0fQrWxgMaH3uLgLVjsMLl+bnBddFpr9rO17OAiXTnFHv8USJl
         qUSNPKcc7WssZkRAqD1vCmsg5R4J8Y/g5u2jSTMMpREtg816LWm8fWNnRLDJ2HgvTXTr
         YGJ/1j6YyWBPwVhXT1urjk7bgpQTe8SBHPRO4A58oRPkGq38b1WlZ1rCCOb2499tt5aj
         tEtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162642; x=1796767442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=Ogevcgt1zAJndKG+PWb7jhJPUCWK1UN/aOODjsYuwG7ZU+YsKCTHE0yLbH6njpAZ+Q
         xWY2cYfJ25vrBHx340DpSC5YBSyrkzxoZx4Wzuyjwu5g6ZbL4Xg/HDE6G3zss0oDwIco
         OCZfypSxQ1XbF63OKZdNhf0zMbrQ54fsGbF7cDvgqF27SHcc04h+PD4nQcyws0gzQPBB
         8Y8kJm5ZRDm7orScvtG2v8+/1N6WzRLcjnwYgbhWAA5gPUiVsEUTsBHtGDJngeG9Wyd8
         QKV9Ut5453xAd03avF0z/Ajvt+rJLiL2FJmbFszZ6swlZXpjRbVWf+WQ50bbIShfFmq1
         6rLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162642; x=1796767442;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=QKWm0Pub0uz2ZDgZPGNBiepMqexAoRZKIPy7BksP4EFq0wCaLFGERwipIv3mf4Gc3G
         3xBY8lFyyREJ89DFPdAhvP3QkDAflU1syil1cu8ALu2kxoYbOj3/q9o2HK8gjLTbKrVU
         +qJxL+aN0fc+BYXtvLEYF/1bIgmCaIOUbutUxmNlYSKum/OPH+m3PzYPY/cjbEE6tUti
         IJaTkpwAuK6kMdegDXPCvXen/CHbkDFqz1Brt15rsRFeGen4t6iK7d6YO8wF7t2d7CB0
         5SZiKe90Lq3IkwOGlu31hldHbo7nUGjGv4gKv1Kcn6Rm3Ys1vjgN6NVUq4l91SVGljKx
         hwTA==
X-Forwarded-Encrypted: i=1; AL+hErHllFOYM/uBHicjRjHK3L3dN5HHEY0OhDw7bnOU2MH+qOY2MwCLCo3H6xliO8tk3Rf0cf8nUnOzLzFMWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8hGRRmhfQu4SJvGeQSMJosia7jcUOuOLLzgQQQbWGodKdOIq3B
	av2X731VOfDN6TX0MUKDnVrC1fjJpAo5SISqA8fn9j5YQ6AJaE/8fj1+IKhWCcmjfbfEk0qdi+b
	ri83RLt8aXCDW/unOr3/TfNi/KnrXSBs=
X-Gm-Gg: AZFdTZdyQGvdiyoH2OxZCx7Ft4y3IZPHR9tOCFYc3xHVU+zDJ5aEWEXWR4/lDPhUiDL
	5VMArfnADcltqTl6xqAAWzLAnfA192rRX3gY1dwYTSuYbzZyy04IsVHl8Bi6kE0LdgbX73xLMEu
	CQbAXUCiu5PtJHSizL4h51iGCnIVEAUKzsYk37gqmapUvylRlW9nn2j4GnsH6efU6EZ3moC9dWd
	PhJ+UNuFlY8QIhuiCNNKsIt+/DuNBRHGKM54NhEYbPQxpLzBWB2EIoFIWMP4NBtgS9PBecqCOOO
	cJroaypF1jcsCx8f6zAn+Jo/d41bxh42mLb3gscy7db/AwlwSj49WYTQRKir89b+peWvpwfV25e
	tSNN3IkihQBJA9x8CBbAt/Hgy2ofg2qEqEcL3
X-Received: by 2002:a05:701b:4503:10b0:1b5:86ea:6c01 with SMTP id
 a92af1059eb24-1b586ea6dcemr21494526c88.5.1796162641862; Tue, 01 Dec 2026
 14:04:01 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
 <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
In-Reply-To: <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 19:03:50 -0300
X-Gm-Features: Aa3M54pjbsnyIn_hRhy_HAQ2FzJkflNRbsxfhJiFqXC6rx4AloWKdNYe1tjccB8
Message-ID: <CAPKD0Hdt+VKAM==UJt+3tn8YzSdio7xzdvxCKfnmSq7MgaiZ-w@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7 Gen 10
To: Marco Giunta <marco_giunta@outlook.it>
Cc: devnull+ciro.pedrini.gmail.com@kernel.org, aer@tuxedocomputers.com, 
	bentiss@kernel.org, dcemin@nvidia.com, derekjohn.clark@gmail.com, 
	hansg@kernel.org, i@rong.moe, ikepanhc@gmail.com, 
	ilpo.jarvinen@linux.intel.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Sorry, the v4 link above is wrong. The right one is:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com

Ciro
