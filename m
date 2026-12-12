Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105248;
	b=TrDcgHR39xLMGD3dCSJgY/V3TOWGDqkz3S1qNQBT7g25pOVoBJkT0G8mcOkdfEcJA8In
	 +0IOqYsTnI26sJEFB9thBK57Co/MDIfy1TGRiLAMk8Cx5Lpvec703P+qDDfe09RulTnvG
	 xaOoXoFouEvPihMV/FtCypT5Kh60/VgrlbB4M3Noq5F5kx537pLbFNxd2XrlARbk9rcBI
	 PGmddtBG/8somq6b9FNn0b02LdCSMIXvNFJ/hCHLnXLvPXBHxJT0V8sSubBVMJFXmkFx3
	 zlii2/ktORY43L0Vwqm2DrKcB55DCcS8fnYjZ5+VG+uVhgIkcHiTClE9ayMQ8dDL/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PGCc8xQlJA2winasAP1TrCdIU4ntlk79YqqoNJG7YFw=;
	b=Xp6kIubwTREM0X8YzupfFd7AAzqS1sN5zHCmkDLupcqP648t8ZQvw1W4TLBrFylrfOSF
	 Q9+pN8EuHMGwo8bPswr/SrGbZPUGa2zIYkxC9ZHaypkSk4y4FZbMFLaTIwsy+RJLsAcya
	 l+BBv4ygy0suu0zgf2ebsGUSHItPlPmR2WkKO/oTK27adluVLe4VaJC9QV5ESVXqNek1x
	 5HiTLp84nUqj+c3/PGjYQqelPddXEl+Nv2rwLIjD2Uvau6fiEPzgkvQEN+xcimz/RL7iO
	 tcBMfbMD/+3hQtYYyp3ANfRstqZWZLc4PRqxNEHPPp3cM8JCa15RSN9sWtkQBvGvBgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fsqb/HT7";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6DC606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsqb/HT7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so10826555e9.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797105246; x=1797710046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGCc8xQlJA2winasAP1TrCdIU4ntlk79YqqoNJG7YFw=;
        b=fsqb/HT7cWvaV3x7fLg45Xesx+uw6S2XeemiqMqR5QycIcDHqBrrLU2p70ip3kfbit
         JCukQdUqMdij8sn5YstZXDvvOcU8og/83qLb/l6bKj7/yjgbvp1a1vKx0zfn6STGCxWl
         xOEIjCaU+6cNKk0a7z+mbguBDvX4ThzXwm0DV2r0Q/qOeiN8fqXjPZB2vjOl+DUcCjPa
         eQ5PI2CiZzVorcQQpol5z92uJdjCrxr3wYK2hzXHwo9PIqRZ/pPLFJyQZpzgNtGjByXV
         ybiZwgu9bHnw0td1L287zulbumm5ZBxT4ff1wgNJYAQfvu4TkKpXvewlsi9MMldGh8Ml
         qtfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797105246; x=1797710046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGCc8xQlJA2winasAP1TrCdIU4ntlk79YqqoNJG7YFw=;
        b=pDXZyZDC2VUs1iXnwhSN9kKsFhIvWVK8hiy4fPLlt4pVwius8PQPKy6R166b1LHmgY
         VZ/cuNZNyz1JtVQ7VBlhgwAS4/3UoMc5jmGoXYsEsPDsC7oHcVs3ZunE37gxpSUIW+u2
         kTfRJuALbc8qEm0kcckaPs5+RdF+xQBqEi8AQl8f/VqfIX6mteMWaJL1qYHGNHbYqdwm
         zM+lJBv8Bc/w5bHYvggt/thA0JuCuYdiyEv4rfzRSjly4VazV/lGKbGJpcIAqKgRNW5S
         SfCaH7cEOTy2AKct5sgtgbSxemkh/lwQCG7gG2M/Y5SHpNGICNrLn1a9z/ATSk+FAZHj
         TNyw==
X-Forwarded-Encrypted: i=1; AL+hErGEedCWeooJWW5/2OzkkLKgvwl33FD/rnQo0uP/7krxLNY0lJS7OlNWOELwU04dLdeWR0eEwm+J7dZmhg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9nEJa61yY7Jj5u+e16dWM9otE6wMHYi0gbYWL27ylDDxQ2UKne
	V+RiSDEi84lxKJLCh0PwvcCUkpnXgvfzTxPNDB+gT5hjlur+Lx9tKgaN
X-Gm-Gg: AZFdTZcb3Z8jD0iBqgAHuNzgWbC9P4vzE9jQoCOVj380OBAhM4umKWZzqSFhQWI+BIc
	iOJPsU3lpzHFvqQDFsP+OJe8jCV1flUHmftkHXzi8NmOkH/nezDPjM4UvEGUj5iBkcAPkpv2b4t
	lFtAptIYc4evanJp1E64YQPG/z43I4f0DjATIKH4IVOPIXAQ2oSysltbz86AUuqFuzQExvJud1f
	WA9fkmmMWV3vmfkfGS3P1+a11idjoDqU+I83ypfqku2Wp5ZfqPD4uC0nSGO8VPIRMJjc0PHRxMX
	Bq3TYGjlemR9rIwOZOAv07RON4enipnPBPy9mGgYsA5tPr769ifR3msFjS35DkUbrQLMgS5jaAF
	Ljd63GzZDS0M7dBOxrW9moByOCTAXJyoOlJLG2TZcvtA1Gk7QRgtGSgtpwIG/iDyUpodglhVRS/
	EzA0hW3Qt6j8GDQXa34UnqQF3y9fuPUKKp0dUNsiISQT/zSVNNRSenS9UyNgE3q9riuil1MQCuk
	WwhX/NFXLmJNdDqbj6dqhdrhS31DTveS1NY4rK5lKr0nkg1eW/k/1sj5mOZ99y0hwV1qSbAA0fJ
	Kiotyle6QYKJ2tndANHMoKfvTGgCn9qCGbepLgN/JZe0yd3eUm75iwiOtg7PT3zpWteIajzv4Lu
	7xSz7c2xnhFbCPWc1xfpjBdGtQe2Y
X-Received: by 2002:a05:600c:a312:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bc39a6e5d1mr12594705e9.28.1797105245931;
        Sat, 12 Dec 2026 11:54:05 -0800 (PST)
Received: from fedora (xcpe-84-227-42-200.dyn.res.sunrise.net. [84.227.42.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm129402355e9.15.2026.12.12.11.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:54:04 -0800 (PST)
From: Christos Komis <ckkomis@gmail.com>
To: 1971701189a@gmail.com
Cc: ckkomis@gmail.com,
	dmitry.torokhov@gmail.com,
	doublej472@gmail.com,
	johncarlo.b.austria@gmail.com,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
Date: Sat, 12 Dec 2026 20:54:03 +0100
Message-ID: <20261212195403.150776-1-ckkomis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <98bdc327-68a7-4e8f-9ab4-5f838e04a398@gmail.com>
References: <98bdc327-68a7-4e8f-9ab4-5f838e04a398@gmail.com>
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

Edward wrote:
> I can also confirm the mapping regression reported by John Carlo.
> With sticks_to_null=1, both analog sticks stop reporting input
> with the patched driver, while the other inputs remain functional.

Hi Edward and John Carlo,

Thank you both for testing and for the detailed analysis. I agree
with the mapping regression; v2 will apply the unknown-pad module
parameters only to the generic fallback entry, and will add the
Fixes tag. I'm short on time this week, so expect v2 within the
next week or two.

Thanks,
Christos
