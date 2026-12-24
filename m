Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148055;
	b=pI7ALNsc7f+SjpTzlVa6YR2z3IzewrLkxiEfu9yYYD30HdWvgQA13P72K6XeJVvvny0o
	 cecbcPNphYTaN9RKAxgDA5Qap2snlFZSF+N6/7lCkk/nCgsMfv1xgzT3q9MycAgnyTQl2
	 0CQLYRxHcVdlwSNXo95gVBoD0v7iNMLXy/7u+1zSPTt9Hx6H0tdvmjLkHqcqWo3ECdBw6
	 pNFgDib84IpRHQ0/bEbGW8+hPnZfgnWuaErx6MYN0L2tszoZzjqhmhG+xiWfV/uMA1hTi
	 kvwi6lElksb7gBcCRmHvh2cXlRe9F0tfNqOQGrMK2klakatX9NrIr8QcJIE+CCXlEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
	b=IHbXzo+/gYulRpD7q7XhFvGyqUb9QVxbl9NNgzjsdzFKD4q/6rXS5TweqxK0JaT5x3tR
	 CvyYmylPxxa3GqLaepj9SIOtlbSF/O2PiUEYwDaI2sNEaOnFzXVk/Qw3r2pBE+MOYd2E2
	 sTHzfAqo6rbDlhhblLwUhNEcBu7pG9pIFCP45x4VRtQAv8C/S8Vtd40K8RILZcVDSUWkd
	 RHPfy/uLmKpx/kEvU1ZQHNowERkFiUSBRLYw5iPsj5jNgAMRiyYPv6BbwB/NCRZNnCLz/
	 Nf+twkGOG+oYa2JShOeLzH9an8djX4HsZz+rLPf6Lqy04oiglfwyM0tvBU191y2erqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmz21qn2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDD9606A336
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDD9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmz21qn2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2028498f8f.3
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 13:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148054; x=1798752854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
        b=Vmz21qn24Cmuh7QUa3uh01JQbRmtEIaddD7gtlPCk/CKQ0ompjGdZN/46JD/+BSZzc
         yW4u4aSM1kbUvAW1UPocB4BQgIkjqvZLlKfsh37zCOVvXIJbRDrKtE21g7azZ+QvRG0k
         1PQbk7KBLxAP0fEpF8T9J9sOuxs+o+zmMrq6Cc7s2xx85MCrSlILhxKN6GtD6DkWychi
         o6XtWx+k5ahR+n79aZhpt5zQScK14VvckP+ApdL99cZVKCDK4fq0/06F1xRZlO9XGta+
         pYHBrGHJ16I3ydPEVV4LAijtVWNPxmP5HXO4SdVbt32TMpbFoVcbH28/q5qOKpAuD003
         t/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148054; x=1798752854;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
        b=VsMTJ1KvU/DnIaUnIw4brdBnI8dONvcCKsp25WvU3LGgiaUv+sfT4CVJB+lcs+6ZLK
         O9WnVKZxYcopQqzZY/nb/1H2mBJwybqHZIzP69HnZaLXb115SqOr5hCnVu0r+/6Mmd7c
         Au/29Lev0NZ32AHktwa/3y1elo7Q2VqcniC7AJGnTC4lE2Vc+67SjRN8JIO2FD6BFKUd
         Qcok/MnMpI49JLm9H39svZ2uEZ+5oL2ookdLYKlEq/3ThhZsxi41WKSTtVmqxq0LrMPG
         9FEAYN59+B2MrNZZ1NfkwLSBmkjQxlIDEV0uXVA8/wJqLdvjrnIOrgs5rOF33A4mKAm7
         1GoQ==
X-Gm-Message-State: AB4q+uGWj6lPPXZ3lfGdb9IlNYfEdlauhPy1curOrgVriJo389Atippz
	ofcvauRuH6NwO9Bi8xGr8ey3dnOgYHbxugouozQgVxT7TQZAd3uzcm+3
X-Gm-Gg: AZFdTZf1ZLnvdMeYdv99Ta3qBw842ZN2zoA5gsyzCMZ0z4aLaocFIcNaxKmK4dnzdFK
	FgqNg1QBLOUeowSUrwLgLTKMgKXQ9Xr6hSNrSZBmh2cti7NnZQUb2H7JOSqmKSdkwoywo+S6Lvs
	nKXaYromclkTR7NlSYvij0AWmK4Y/jqFQvuLpcXXn9HcOELpI4mtVNm3/nLJwrt3Js6GhtvY6ah
	AwxWlYI5ZXFW5bnsUpPN/vQSMw+aCqxeZjBzmZb1jZQgHzvUV1xCxbfCEN08J1ecnNv9CCcKJMa
	5OScchHMD2JOtr2XcH8HwIgTRT+D3u5jmDNisZv7YqaO7POuM+nIkFpiwAdn5oeoxFl7THiL6O7
	WGjAmpzqL65qY2g7kpC0tBGp+hJMDu/uwl6mttI07aXdGdaocXKJos5wsx82VfG16768Vty8aWW
	/T4+T04PruWalPiyjvIVwwJ4ZAsZT2nT/yUR+yN9gDOvvn+gS2b6jXZKNfrT2eT7/ewtQgkdegs
	95a46aSUY57oTV+7AYup+6Kgj13hdL7G0r1bWvJHq9q6MYtxCLAnsyt7eH9WTSEOyVxXaTHIge1
	vGXHm7dPq9GiK/Z1SWqVqvgWBtxC6Rf2V42h8IUrputoBG0ZkG0BJhxgtCdrZ8i6EhdDrBFpYVu
	CsXWpAnH3nktKboTlKUQ2kwUa7rcBHYHpoyc=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr3865646f8f.2.1798148053678;
        Thu, 24 Dec 2026 13:34:13 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm32158359f8f.25.2026.12.24.13.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:12 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	hansg@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator properties at probe
Date: Thu, 24 Dec 2026 22:34:07 +0100
Message-ID: <20261224213407.404758-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayys1-Mdc1o_huii@google.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com> <ayys1-Mdc1o_huii@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

> I would prefer not putting system level quirks in the driver and rather
> contain them in the platform/board code.

Agreed. I'm withdrawing this drv260x patch.

I've moved the missing actuator properties into the Yoga Book
platform code locally. With the default voltage settings I felt
both Shift keys vibrate, but both DRV2604L devices reported a
calibration failure.

With the rated voltage set in the board code, both devices
calibrated successfully on my YB1-X91L with the unmodified
drv260x driver. Both retained their calibration through s2idle,
and I verified force-feedback playback on each side before and
after suspend. I also felt vibration on both Shift keys.

I'll include the change in the next platform/x86 revision.

With Best Regards,
Maurizio Casciano
