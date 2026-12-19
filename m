Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696377;
	b=eRqa8T6nEBqE39FWaoV3yAScjuuUHlTWVMvri+KIdlKCCij8RV4/Ip10jJSN5GVdRlDh
	 euSG5v/kKRNcTHemSPYX6ZniFBcXLqoeAUgPRWwu8TdKE65WFt+z7yAq1xfYHM8ZjbFoJ
	 pCCpDPdJICfbPkrBYfbTBLwScs98bS2whFv6H2JBm2OxLnY0TWnJS6vNQlqUhTwHKcxgc
	 HEHU1Yr8TIdgWieCeC46XAHonl59TrA9m3dfGd0piRUPDPbvD7UkuuJFzO5H9LirX+2RA
	 Z520XdvR5XH4EBP3DcZ1Nbd7u9Mp7oz8HAujPEeaZXye3ZxQaiPoTe/G8CRpA5iD9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
	b=fPG66LC7XzA1muNjzdUWOVwsgSnb5hTLBBCzAp1HOH6nfNMPddwEB6ulaDAkv3h9jaG4
	 4P5wfWrmFAMHuvvVMrWKxebBmiwzxMC5xS8BhFjNBQ0VkwU0ZL3cALHOz2CQSMjGb/653
	 pjzlJis2nMT+mqxvpw0osCOTCYoGOkDafUGUkfwiIOnJlQEdaReMaD2dVKw3ZVjdoj624
	 l6VrK5zgrmXL8c0qR3ydUhVPeA/MIOf+4wyi3J7LU3hNJcUDrQ+0DKKuWFSLYhFigdKOw
	 GOI4BVkTpwQ+9Tram+ycfYb4/TVNBYzdQrFq6IcZcF2ck2egYWBpLgBE84nrz2IzSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySWVvBLh;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1871C606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1871C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySWVvBLh
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso5105461eec.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696376; x=1798301176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=ySWVvBLhf51FgQNgQfNbkWblSmtig6KI0atmmeRFjKyXyIfFomrPzlnq9mCm9uNDRV
         6/K5wbUA+QV+WapdqbSV7tABhJ0rVfmYXhg+7q5WrX85A9d4SV46pW4F8uBFjhHSfUEd
         iuIOZ6+3hNRcwBhknwbJTg8o1AfMO3RJN1PB2kWumqkk310lyEf2e+OHzmR8FaD4pWt5
         O2GUGnQG/Y3gEKhChkaZg1s+6oRWPsN9Yxp3w4qc2L9PpEFMdP1RO3NlVG/DHwf0eZOo
         dRVHSXO1bZ+b3JHRKxgYyQa8Nfi1OZ+BNYisjXd2cU0PNByPOrCfOqIVaarmC+HFIVud
         B9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696376; x=1798301176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=tgH29hpa99L1qqSB0QHQghLXRgwELMYVrHcnl4v7dyGzegU2c+RVoYiL9elutAn6tz
         Rf4di3ILQ4ZKtoQkpFMB+fiVVLlaLVRxj3l8swbgl+lnfEhQCLlL9EZXu5BKxsb/2nCX
         Q1kLvVeOxJHnte8HlHJTlReCsnvRn1GOhegkEJXNBlHRFfSg3XJ9DC8SZ7fza9TiMtow
         NRQyf+dzmvpNLKF49+0kXswxOumiCAuFrgXBlokFFWFCcID7bDmiBcQhhtvcadOGCo+C
         ESpshe9c/DwzTxRY5tNlmbgzQXLAOcq/EakNxqcsVIZ/zAD4h69Rpyami1/7EOnSovEr
         amKg==
X-Forwarded-Encrypted: i=1; AL+hErHk3vGYWamFrFAWCFODf+1nzdeBoNfZqkQJI9FDdFtn41E+chjiYRO24wvhfQnOV5XYwAJG16aNOT82Gg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2TDHzENLRqVFjGlJ48jTwUFI1UF0iV0DqoZMsA912YXoiXvs
	pEaDy98CSPtgRmweZpD8vU+gG+Tr3Ua/eFCAOD+vZxGJqyOexXc3VaXwi2qzvbiw
X-Gm-Gg: AZFdTZe044+Glx+S1r8V3zXBJSmXuZ1UGX0Vv89XSnEamqoNLRWeZ+y70IGtGXAUuCc
	bvEPWnoPAcNjg2DOBjsAsWxZDGBjsQufDZQoMFAq+1fyYMODE7TJQFRe4o3jUWMGIaMLmPxBM24
	QsRLPlvyI5HV60zFAy4mXA3CT4lBnr7hGEeLgfu1YyUt24Sox3VCG6sVID6DCVIV+rS3AfdJXFO
	1WBPdZAc540riFLyHhTKy5pTEAurI+5qVmLyh/wKDWJhLvAMM6UQebLTpkoP+jS5v4iOxEJ6lDY
	iqnqkNonEvAi0wIaCD+C/fv6xlt3RXj0GWA8hWKKMEAz/RLSXcwdrvidy+4DmY4P2zMJy1AjIdN
	JK/r/H31nwpUA9mhYybnmj+BlppESBkgUm2W6ePWFjvE7ecLOx8vuRNK5Wi7j4NpRePwQFlQVhX
	lwhaYm3trRpzD5lZgyWSLm6wv41+rOXGqidY4njItIESa+jRb+qebLEavqqPnls83FZCIE0jOrT
	YHiaBMPfkteZ0N0Q8b+N2SfjAgO1gts3lQNDrM/5XQGit5F18pWjl4oyDx7Cmav6YnZPTUQIu1s
	jITiXyAVvbEHjpTTyAE3W2lnqhDgdsx8OtH/El4hE7Wch19jC6etqv05AsVseqNKeJktBoiBbBZ
	d9oh8O35X0+mjA92aesxF
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr2840175eec.25.1797696375889;
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] mfd: rk8xx-core: keep the PMIC interrupt disabled during system suspend
Date: Sat, 19 Dec 2026 16:05:46 +0000
Message-ID: <20261219160550.2496966-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Disable the interrupt at the end of rk8xx_suspend() and re-enable it at
> the start of rk8xx_resume().

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
