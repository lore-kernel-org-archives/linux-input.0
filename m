Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056033;
	b=XKgtD1SbCwG7y0Eh3ddTycEOSC6kNsWBSMx+Y0Utjjpxl154q/gNNop1QlPpPYYJFFtY
	 a6YFRBjk7jyuFzuk+Zm/xd9OCEZRMKAVHyNgdjk0DxXp+17S855vk7pTOCjrm4ATcnK0O
	 IVU3M5NzjRiD+R6Y2N2+Ll5VzO5mZ7S9R5JcEv0RHdBdVXirKswdNibFlSg9cuVgWH2k5
	 7Fc+J+fMC4asJEqq/BSkutjhrsHpUf3E+RDBO7dIN0gTGBiZeMgho6LxZzgSp4nzM/9PO
	 Mp5Frni5QFX5SRIuElfQzL74p3nSC2iacyH3Y18hHROjcZN9Fy7vrgiZIKWBoT3JomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
	b=35fixXbhQ+2snTiacidHZ4h+lChTYFv2bJkvadVnKi26U52cbByjOZRVKX7pHnm/sRIf
	 gcgh+KWkHFeAPT+GdJ/4ie7xwjasWR7XDTucLGoe0nF70NjnYEL4TxnryaytbZTNe6T77
	 FKVkKDqy+1I5TMJdNGkYuFce3VAXDc67xbcsIFx1Ik9Eih1TyTnpR7SlHs25jtRaC6/BB
	 rmAm8KOY+ITrEd/CeC12XPgFnWacP8Br7zBwLt0GACivGI6Ksb5fTZBRQfs29U50bwZI6
	 ckgvveTQIoiVE7UaX+2sWvfV0aI+5JV6CUiiGygy624N2MP23dzH2pjE4o0iqbe5+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C71A606A32A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C71A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ab4354db11so105504231fa.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 08:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056031; x=1796660831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=XgUA9ug+Oebn1BWTwrJKf/t1tAD+C97yIUEIMKB9LPV5iGvwnbSdSLmyMAa4QoSsr8
         TJv9VuHWdGuAft5rl3S+aZ7EJRlSYuNbmtjKBTcGQyZ16/zsMnNvhML0EQ2/28iK3Cdb
         KGe/iK2A6SXQETWtNvOYlL5GRH9dgIPhg9BL12krGQ34RlTbg8cYaXfT29Exqrtc5Aj+
         XH3IDdlTX9ZRZ1F68KrulI+jWKVB8K8RaFOp5XMtfXQs1F/vpvw2RuHanw9oKQXrwzb7
         qWnKk7Hp38QUJDDyt3xu2AbGzUNJ1or4SUMhh5Rq40sIROhOsLzkO7zyDhjHJHFUZ10c
         yymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056031; x=1796660831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=pEfeuDkRXDNvumD/ZWa4vM6XbKNCId2lMhLNmqLHgFf5N8RMCU8Ca733PW7M5iaoIU
         nd0ivaXdd7/VIRwS/Mc/zX5iFgBzk0e9azI3zYr/+2vMlunVfeh8Bg4RhxADp9HvoTn2
         78JO2oTk9xKPS463iDOvho1H2Kj05rWWaNsKQ1lRB6y+puflL2VsXoiLBep5QubOzFX+
         Ma2b10RGXGL4vg1zwqOY5USWq15Pr9hWqgoxkvv1n04vegDKk5hwk6yhedVoeVsDqmmY
         Mfuy9WPS4RwpXSGR0BComjX5JrsFnIkvHNMLx4JiykGcAKQG9cX9aqaQMg6t8bETHXLo
         gxPg==
X-Forwarded-Encrypted: i=1; AL+hErHz2taC13j/2QfvAhqzErp7Y17oLgcU7z7OUpB6OrxC/sHRWOO9rpHBEmEn/9OFhyv7fW7ZZTANhHZEGQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9y3SCmbmV9jfoKYHh3nlagS2jiTJzTKK2zVF7rVQw0TdeUOQd4
	1eDE3QwV/b/bEA6AAp3vd2+NUu2EHUJ4mqixlRrKWM0GDPrKtoI17aLM
X-Gm-Gg: AZFdTZdbN6FPVAOiYlZMOJMHfIssvy5wmhaxIarR4jJM7P5EvIMWmaIO8dmqM5DtbN+
	gi/vFvBB61dycjuJTy+fkEpai2zSJvUlVp10fbY+vPIzdqJnaPUhKtLuXlY8t47+fQ9v7YSCgts
	Fo/bZClno02j0Kvzh1RA2MfZRxwIbBtmrJ73cxXzD0d88D1Jc3hDPdec96SGY96hsfCz2nDwM2p
	8vRf+meN+KRi5E+nD8q6Tg/DsXGrUmrUncL1avo7D4IMPnShOU3FzvpuRSmJoEByM7poG79lrZh
	4fyChwy77R3n5KKDsyeHiXAWolY/OzN4+68KuXX1ACVf7XBMNaNZoSLzcykHYVyjZDSIxcFMsVt
	947/Cv74lsVhp97YalZtVEFq4s/A82jSaoOQ8i9tWsmZ7Bal3CoNPRKpDQ9/o+J4kVvy7pQvFcN
	HW0iBmv5uYwsy4nfOPqYR2CcmZ0BAfoldcTZuA0wWNEi9139YIbtcO+5Tzw3BxsQxPjge3zt5WC
	4AG1uLpJtkZcy58AOCoPm6OwtomH+MqGIDuhRvCs/zQI7LPxVOA3j8K3K/xhWjxjGbsEVO2YRqn
	CLXLbL/XhVRgoB4CaXMYYbsS0DXiwjypmnUbzzZkRmkNjFsPIu2OEuc1dgN+mmOQ7xFAs8juCwU
	kZWgyxIt6GKmLjkQE+yqk7yjJuFu6yDqg+JKm41LQumo+wejELEy9R+W7XH45c72beBil2wHqKW
	v22Cr9mEoFBbTJvwIdHlfd9k6Sta/1YHc=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83820031fa.5.1796056031334;
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm90175201fa.15.2026.11.30.08.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:26:56 +0200
Message-ID: <20261130162656.1178045-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130161634.1162156-1-gabin278@gmail.com>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz> <20261130161634.1162156-1-gabin278@gmail.com>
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

Same on a second PM660 (Xiaomi Mi 9 SE, stock Android kernel). The
vendor driver sets this register to 1 (800 mA). Writing 2 reads back
0, writing 3 reads back 1.
