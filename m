Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622038;
	b=LQtg0mLRLRi0CuvTmBFE+EfEBLtidKFJf2XThBCAyyytDG/5r5W6yFxaAMNSVz2XxAO7
	 uXEVavICWW/a7VOdu4YMf+y09+0tycqmvakFMACckx8VKcFb5ia044uPmLl8dj/vPWGdn
	 uQH32kdpTkFM4BqKYnVAWtUDYT+JtgDtTM9I+HTBCl/S2GBXV58bJ9GE03UYv9PPGnjsl
	 rxxJFHwDMO3O4cBQRDSsZnGAlErDA9u0sTdnUhzQTm82J0MTGbLPA9Mi0rj61gHpkr7y1
	 QxF9lZtaC1exC83Ln2RsQJ0ZIpuMjGYmvmOZTI9EAJv/kKiXv3TFRt+68UV3NwXnqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cM64eX5NdeJ77ifDCv+sJ963/he6ouOyvfQW9W337Jc=;
	b=oEfCbvY6Cx2eYHj5Bk3MlZsZewf8V0DGpsvSdMHwCI6SWLNnGzLR9Oo/iVpQFEhNADeU
	 qZLfRtZ/GWkQSNSO7QezKnr4wZuVuXXJ8PBpHAxnIEQis8cHJUPGBiswtCuPPJdcSest7
	 xaJfrryEJg7Ik0qZRU3lLYB4ftUnvTRuRhVxKOHitp4IDetoQ8578kmRd/Kd9tHyDvvnw
	 5LNGHUqKOmCe0Ou3Kpug/38MKoZ7ggBDvWlUtqCvhQHXcS84bgOAMWZejqkhqq/5JCdVQ
	 iWyb2NgTRwAvWpEXl01rAqSKoRl5DmG66eHfMHQrS3H68bkH3GjfIyu94UA3Q1QlYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmkpTTWQ;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2418606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 05:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2418606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmkpTTWQ
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1727453b3a.3
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 21:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796622037; x=1797226837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cM64eX5NdeJ77ifDCv+sJ963/he6ouOyvfQW9W337Jc=;
        b=hmkpTTWQRaZhVAOg16KdIOwuWtGaV7NrVUwztjGnY4JYBdBUnK2nHJkvzBql6rdQVU
         rPW/kH5SuqVeAmBtkKwxSMYJi2+zg6C1MhJJY8Ix10MFwwHPNTVMnYfHiAc5KpctSiqZ
         CR9Iv38Wq2A8PtPUCmxt4CHAsx5RFl2MgecQntIVnV89VnqP8LUq8mp2fpCkOWd9KxN3
         DRJI9HqXKZe8ucwdF8IUBbm2WCtavZet7TVJtm7IeSHkk9F/vG1uS0lfYa8c18ydpnn4
         Be0/Cfw1MYqaiOhmOJJbY2Iwb8qM02ID0NQzI3As9xQa+oWn7ks4hbWNbJdSrMv8iapJ
         3/6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796622037; x=1797226837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cM64eX5NdeJ77ifDCv+sJ963/he6ouOyvfQW9W337Jc=;
        b=eRHgqdM+suxelsCDGg8FMfFr1d0YF/5HAjkdsAi4LRu0NkC2/D2i7NHmlcdukvmxNf
         GZNAigay4aJduQuBxpdcYivzAuGL6/caIyENLiUSACPnVvH8tsF714TOIjEPMCc9vgR4
         PvvLbx9velBefw+vhY1B/95aXiTIEwj29ZYTH5u44s2eQv1cosJdc2aTKsbIPLso8jCN
         qi00ACtCc976qmTdgBWNohphNEy7lx+GIwFPLjInRp7x6vhn2FyGUFAZyoDwpbV5LuBT
         ZfAV4SIgMVPAZKXrkjQDFE7SrSBP/c6LNFWvLVx5F/aKoemraLUjsYXdT+tmnlhB60B9
         MpGw==
X-Forwarded-Encrypted: i=1; AL+hErHJl35HacInZAahYwZCc1kGD5h7/nhc20ED+ZymJi3KJgoupq0dJt1HIhSeWxNPYBFRag8XlYUAeqjuuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/CGWnaAf9kYpX9ViszluS3we6hujaGKNCZB9FtwmLD3pwEUVQB
	ZrQGJmCOuPhabprYknrv9DJ2zuMCQsv9JWskhWzwcfRktEd09RcrguD0
X-Gm-Gg: AZFdTZcJV278UA09Ih3qqrU/1zVOMC1stM91A6oVjbod/Xza9lRSoKbWSyDsuaSQa5p
	d/R4aqKmzv0sQIUMvMcxc3BQdbOhIxjofkYmWxAKbj3ZpF/YXNFQFsO5PaZas8uxgsLc0lR1QYW
	gHKr+pwpHO4YTpQp3iJhIWcz/EX6MyfenQ8rSiaWFnyWtBTvOBz9Db3jVDwdIqLni3ytcskbl/L
	yyVr8XbFdi2nqlShBmb/D9zM1reyf9hH3KySzaSrjIZ3ezD0RX024NhNrJk8ArGH6GPSWEiVihg
	5vr4SD28QBmn8+M5Xs3aKCjtnzHtonRufC+mdgE8antLGzYLGHqO38mNbwe/MwZQGlLt6agLoKR
	yNZ6IINvnJLjMKjyLtHE2Wl5JhCCAyDVtfZZdNzVdmIbm/HFzFD1Mnh77TNilYpa2g+RboLHA1M
	b/CrwBgAH0F+FpI0oJlAZle7z7SbCpFA+kMPLP16EIF1Qt/zZbKNRSMJvi8Iv1mSwsvLuxkeH8t
	c0qurYeTwcSjuaVyNeocqF7hXYVha7o7lMm4PwL6hUmiZRZ6xBvyRHl9eo32/MVMRWKYDxVrNHC
	pEfJ4PUF5Y7yRmtM1p4GhgPNDy+7vR2pQJwnvQ==
X-Received: by 2002:a05:6a00:1c8e:b0:89e:df2e:cebb with SMTP id d2e1a72fcca58-8de2edaa253mr8355547b3a.59.1796622037114;
        Sun, 06 Dec 2026 21:40:37 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:bd2c:ba55:ddf7:bd83])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1dd454ab1sm767824b3a.41.2026.12.06.21.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:40:36 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Zeknes <zeknes0202@163.com>
Cc: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: aw86927 - handle the AW8693X play and boost register layout
Date: Mon,  7 Dec 2026 14:40:33 +0900
Message-ID: <20261207054033.1189-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <179661800997.426268.14973275805120373288@163.com>
References: <20261124045040.559317-1-xiaqinghuan@mail.ustc.edu.cn> <20261124045040.559317-6-xiaqinghuan@mail.ustc.edu.cn> <179661800997.426268.14973275805120373288@163.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 07 Dec 2026 12:33:29 +0800, Zeknes wrote:
> Tested on two TB323FU tablets (mainline v7.3 plus this series, Fedora 45
> aarch64): while playing, both chips read back PLAYCFG3 = 0x10 and
> VBATCTRL = 0x00, i.e. AUTO_BST enabled, BRK_BST_MD clear and software VBAT
> mode selected.

I see the same with this patch on a Lenovo Y700 Gen 5 (TB323FU,
Kaanapali) with two AW86937. On v7.3 with v4 of the series, and then
with this patch on top, both chips give:

                                     v4      v4 + this patch
  VBATCTRL before any playback       0x00    0x00
  PLAYCFG3 while playing             0x14    0x10
  PLAYCFG3 after playback            0x17    0x13
  VBATCTRL after playback            0x40    0x00

Timed by polling the chip's state register (GLBRD5), a 500 ms rumble
runs for 508 to 521 ms on both motors with the patch (522 to 560 ms
with v4), and a 10 ms effect for 10 to 14 ms (33 to 37 ms with v4).

The Tested-by that 5/6 carries is the one I sent for v2, after feeling
both motors run; I had not read these two registers back.

For this fix, if it is folded into v5 or sent as a follow-up:

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
