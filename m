Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329001;
	b=FaPPxD4Q1FEaEWqKnvNQzOSE+ORgWSLvA8xw6TKQ0f0V19bKTn82uUfJz2KJ5h/D93XR
	 IAdfLMBvZGY7BjOpWNALk3Kl8mFXi6T5likfWSUTB8N/doYGotkurguBwoA5OLJQfV+eP
	 gLPGt9cUB1tFGhHLmh95X4Zjr0F/531cObpUs/6ATAIHpo38SrEz8Stp4fltbNV2zCMeJ
	 G2NmclN7uGZ8yP/HUE8YPywFmgZQQIT6d5nJRGJHiJVcWCITkrBNarcNoic/y8blXTBLM
	 DY5pcbTMKU2jkGvkQm7Uzk3OLB7KAz6qi/pESccVRF0fCNpPESfZ7uI4IFvm3C9t3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cq9ytj6/ULXLFBpx7tq9vMn/kzHcwX9dcZ4F+3m74Ls=;
	b=oDSscb+PRsos6MsIaajVMF3PLhEDUJQBpyf9Z7nTocPEExspZ0utp1jmDL0RKxKAxWZJ
	 MIXz9mfnWdAVmu72/P1pJrX75LkWW32qjyKk7YNrJbSbocRTY6r8G6XIi2e6B9uQD1SNH
	 ClYA6ZZtlh/VcQEZf1dx7hWxuXPy46wmyBvq8HwYlP0Hcz5srIbOAnA0LSMp8KSwMcuZv
	 /t+y1oac/Rmn9HInLmN82nYTzCG1lb7l3U7t9ZJbaK7nclE39NMq6kQY5az6Kc45PpAi8
	 cCMMbpr7Ku73U7CjYFOBYggDbX3Nes5sN530PLTcSOpTrKnsYwiN1ss+hrfrgeujS9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5DdOi5I;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80496606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80496606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5DdOi5I
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso38869595e9.3
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798329000; x=1798933800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cq9ytj6/ULXLFBpx7tq9vMn/kzHcwX9dcZ4F+3m74Ls=;
        b=m5DdOi5I7fM4ZNpsounJfsC7WjdTBHnh+ljQE7y4wfxcK6zrv+Bb04ZvpekstAQXEU
         2JfSIzViI0C8UGw0PSRUgIk1gwBvJ3cfvSQ+2Vw8En0a6HkFqNWFhAkj5VGlD286Jywz
         zFnpGOyMiQRATkNAJaPXde3BMPkC2foXK/SDjX8KJKeqCZmvdQeT8/J9TwDQeqZTfDPP
         KGG5QO/IyCnEoP64Qqh++5EoxtSQR1fCNO+1N5SxcmmsYM4X7lTLnT41MaKSHwuN2VHZ
         dWMT/EMUUc7hKtD/g3d9dzk3d11o2RpmWwz0QZKO0lKNiVRTwxrtyxC9FVV9elmjTnpf
         CQ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798329000; x=1798933800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cq9ytj6/ULXLFBpx7tq9vMn/kzHcwX9dcZ4F+3m74Ls=;
        b=sYeN1KQ9Q3KkFDWQzM+Wc3tMCf7hiPKOrrxU6RogcdJacrqmdop9V85k/pXCMRX81j
         niiT2gOyWiYj1+nx3ddoGU3coGsGSxawPTVag0Hj0lWIfjDZQdhyXrirP22mNPs/wskB
         Fe2hgL4ECFt3tEe2rsCj7geOD3LhVeGi25HmLLrmLZ5jppC6mLR99/tKFOIArRZ3xiDI
         azfXPBzo0VmlcM+lzomZkTQrOUt8UmhAM5UV41ntXdRGLjKtanA3lKh232H1Os6uFs9D
         6i4MtaWM2hRQoJPNpVNvuE65jBrB9+sq6qJxzHbuUbcLbZMQFJNQTjPXuhTiAMlbYXZ7
         eXJw==
X-Forwarded-Encrypted: i=1; AL+hErEkeKLCJzrnZ6ToaZdCNx5T8my5RDIL4a9Dd1INBoZXWmSnlliJRJGyF7PfnFa4SsP1cbcwB/F44JvRlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGb5KJbbp2nnEXdtKJHMZffWSAWmoSFEWKLndX3L23Lsy1G6o6A
	Xby5lCWOy60fwYIRBsZPVVbBn4L3Y2vwHJMhh/fVoXo3/wALUCwoEMjN
X-Gm-Gg: AZFdTZfe0ne8BedXVW4OXvvz2hBx16vIdFY0+FvyQtNmzAjR5/KvZLEZaEZNOKIzmJG
	bqUJfEJigEhZAdqhO/erOnJ/i7PoiW4+1xycmtLBmQSkvRXZW8gn8zjALpi6zVOigP/OqM1uprS
	VnwigI4jry5nAylUhqtgWW1K7BlXR1FY3FKe9oOWXEmgj0jwbe0HIkP8i2Glc99SILBFkLi2gD6
	Trmoo4IneRcJ5ALmscsWkEMl+jnyZq/T3+tDB7juAPGJkbMUMpLzK2tqL12VF+PCZFfxY7zmfda
	odSFXJ7bh9NsaijooGoCxP5OefzZCAj2NcygdAsK3IWx1G/4sAiKAn+5L8guRt46iJmKPra/aFw
	l46HD1o1ojFAkKp0y6JM8TzT00sh93huX/YvoWWwi+uZUUl78Giifl6tadXI5bugse36RAvu15U
	roDCdW8P5pBUh4l2NW+JGyeyLfZmn6X3BGRqJWZCyQe41lmp6uzzPN3gtqpg5OdedNHCGJ36cRX
	+P3Rsi2/RXWrVoDBd9yL4ekkTJqHVfdwSLnRqETrwv7jl885Ej7Bou55TY3HlF582+C7MaAvuKC
	tijlcncAn5kG5QBN7UVknz2UlBiUHi01MCGvjOwEMoSsD7bfBF/oXgueFVTxx9uHmxckh9BO4tn
	Eun2jDqnt2A==
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr268036295e9.12.1798328999722;
        Sat, 26 Dec 2026 15:49:59 -0800 (PST)
Received: from ubuntu (adsl-210.109.242.92.tellas.gr. [109.242.92.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm500693695e9.11.2026.12.26.15.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:49:58 -0800 (PST)
From: Christos Komis <ckkomis@gmail.com>
To: 1971701189a@gmail.com
Cc: ckkomis@gmail.com,
	dmitry.torokhov@gmail.com,
	doublej472@gmail.com,
	johncarlo.b.austria@gmail.com,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
Date: Sun, 27 Dec 2026 00:49:46 +0100
Message-ID: <20261226234946.11268-1-ckkomis@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bd60a274-0a2d-4e8c-ac56-7d9ae5fe0e0a@gmail.com>
References: <bd60a274-0a2d-4e8c-ac56-7d9ae5fe0e0a@gmail.com>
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
> BTW, how is v2 coming along? I would be happy to help with testing
> or pick it up if you're short on time

Hi Edward,

Thanks for the offer and for the pointer to the Elite 2 check. I went
with your suggestion, and just sent v2. It checks bInterfaceProtocol
for 3537:1004 in xpad_probe():

https://lore.kernel.org/r/20261226234013.11002-1-ckkomis@gmail.com

Input and rumble work on my G7 Pro receiver. I don't have a T4 Kaleid,
so could you test v2 on yours and, if it works, reply to the v2 email
with your Tested-by?

Happy holidays!
Christos
