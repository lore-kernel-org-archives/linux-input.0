Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395190;
	b=eej63mntLK9jtorqf2WCkPtE7MSS6PKP6Wud91TNk0wmYr8q4RSOOjZNVpFM9xa76syx
	 J4ntT57FxzSrmn2XkNgNnJnUKUFML24Fqs86t0zz9z07Q5k3k36657H6CgQAaeqjGV1MF
	 ByFL07VrubnmwpybOiXLrNnJP9zu9WCvim9aamCkikb+vELgoGjm8Y+B5yzSyZ7P3zCaH
	 eltSQF0DGE+Ii1/KWHPRaGVTdrAG2Yj47xju7LNdMgRinE3RuXXUe2mYI6w1fTZjwQYtF
	 qC4KWs+RLdsUPiiKKuBLcG63RB4KNGCQ1hdjMrQ0/uJD3xqvFptFrGky+NlVrAgZ1Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vjoLoSIRXWImBculdR4IfpiPQ0odNdYtr3aVzsQHmxE=;
	b=LmAulvwS6GYpW5ZnxFf8c5MR73nOJCkcp2+f3yj9b8pm95BraNtZZtMnpfK/aY9zWAMc
	 s6DuQ7vpH1Wh/tHyns2RZActbqwAgihzOSQuK13wIhe5kU2RJnWQS8sRVqukcK3WaumVF
	 rmAlqVDqrcLDon3ZoRLqt5EnDyS0k6qj+NUuQv0vN4zOS0RxFWkjTki/6TEE9fhgkJfbK
	 KJILE0v5LBVRwMkTEPtUueCvvtjEiYz5va7wkqscUHMOcTGH3PxwoRntoLS11JgxTkvyM
	 l++Uq01qWYm9J5WUSMp2Z386/yMqgbRGKd11TwLSSz0BsaopJYwkgWw3OKxTumjB8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOuTAzRL;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3D4606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOuTAzRL
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f721f49a7eso26156115ad.1
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395190; x=1798999990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjoLoSIRXWImBculdR4IfpiPQ0odNdYtr3aVzsQHmxE=;
        b=aOuTAzRLVLpnAkBytBGoeY8SQOcMTfyvvbuTfWOuQ5RKsj5MLCImXcvxlh7EFcovlp
         AjlDWQBKcAoCwpC1z9LqFNZKSkSofispUEBw5l1xDtNb42AuPXejxMhTVIPc91nRZSdX
         FA3W0eA0JbW0WJTiIzZmr+hdF+vlCDyStvdcXvSLLojMpI+TS4qIJ7s93c0OEAHWNLhl
         UVYSQIMS9ygnAXouwLiXeX4eX82oJ7G9Qzgy6ZoVIJEdgelIdt9CL/bIw501LpTaHv07
         IKUwrsIKNTtysmd5btn/x4hQuL96mXNNowko2S3fPDbVKkCGGmjaGUkl1FoiQWKWU3+T
         tbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395190; x=1798999990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjoLoSIRXWImBculdR4IfpiPQ0odNdYtr3aVzsQHmxE=;
        b=erfbvZj5DCJ6/4pBROZlLhv4HqXXZ4CnJj5J+5hJzCx4mF9fVT6OQjqL/mmyFY+/m9
         VbojR0LvwJrwDrSCNgMDpS+NGrHa7xllN5aG5NT04H1ZNVA0R2z45Nu615KcA31GMsIU
         uSj7xZcpiCTWz8Yiy6BBFE7kglNoP/JdTlLB3ecqk4mqpPi8UO8upakr5EPifwKJxqt8
         jxnnsYA9FMCtamDuZUo0I5ovd1QamljJId6D5K94H0Ar/VrWETgfd05eHulltxxa1Mnz
         84oKrew9xugkxKPNLXPfKlduuhMAn1xGWfBe4875AdaFG+Eph7TLTtoDMcC0gIBQeZxK
         4HOA==
X-Gm-Message-State: AB4q+uF59V5iPbzkcqD1xKG04QmZhwc8Efz1ygFCWR33+PrE0dLnbu+O
	D5Qgqtfvg4HH+Cw6ZR2V15t+ss1yOIjkIgiiXkZxLYFNGTcIIXvPld+c
X-Gm-Gg: AZFdTZfQQ1eRCZm7yHbYgPH2ktShNguZpNm9c/1ZGGHXJdugj4gOH7NqQtnivylNmeJ
	iYF6KklfOY4nVtte5pzYGS0LUPgOST/TqHR0rAkLVQXSMF+P0aCBJegZrlgR2wB6jaZ/tnDaqer
	sgz+kMT4LDxAOcBTBI4OrVLPP6DCd8tPlBpVHSvRLH1VutmcBkkk1Aowre1e0644vDVz5C7BZ2Z
	JVU+FlLfkAJrEM7KmtRCCgHhn0ECG5AU6T+8kylADQon7SPXjfO3O34aMNOVDLCbfrkxhympKaz
	yKGt29AW8bR//Rjr6b0x6ARGxtg3vADWr97R6mN9nNm9X812pvn7z4+kv7j1MKLNDNHRmVrTjEH
	i/Hm1hh9zfVT7IaXdqI3Oiev9Ynj5foMLfLfEfQBZ996p7hrsIIM0wsx8g/moBou/okab9QHMZu
	ppDmTd0DWPe/nX2WEJltbvkP4VD9I6KZVls7Z0AmeyLyidBTYINrg2BvFsuyo/qCEBt+rqSDA01
	5JOWqij8uwMXnVYULUh1R4ETPBt1OBq0DqTO+mxtHGTjsltb4Dzvh6algT3VK3cAOjTGd7VrCS0
	IOO6e9I9dES/Yrg/E8bwp/m+CxTOBFs1d0ozXTxUH+QLlh6RC8yp9G2w2swE1j5fdE+YsNSs2X5
	uK84TExwR3iBjkjb6s8ZyAc/Nd/241DxrXxnpwC6DZvErcBOo2X4OF/W0
X-Received: by 2002:a17:903:9cc:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f7723a4f45mr172355795ad.42.1798395189893;
        Sun, 27 Dec 2026 10:13:09 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm166018365ad.54.2026.12.27.10.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 10:13:09 -0800 (PST)
Message-ID: <2327107a-14cd-451d-a697-b9327405b698@gmail.com>
Date: Mon, 28 Dec 2026 02:13:06 +0800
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
Subject: Re: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
To: Christos Komis <ckkomis@gmail.com>, dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, johncarlo.b.austria@gmail.com,
 doublej472@gmail.com, stable@vger.kernel.org
References: <20261226234013.11002-1-ckkomis@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261226234013.11002-1-ckkomis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

|Hi Dmitry, I tested Alexander's patch on both the G7 Pro dongle and T4 
Kaleid. Both work correctly, including the G7 Pro Share button. I also 
tested Christos's v2 patch on the G7 Pro dongle and can confirm that the 
Share button does not work due to the missing MAP_SHARE_BUTTON flag. ||I've sent my Tested-by to Alexander's original patch thread.|

