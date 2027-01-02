Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798859864;
	b=wdUp2T2QHFJdO2OUhBoG7v4bVCWJ0DtS/00NPGIQpQSdCGA2pD8a8TxzpD4I1kLRhVc3
	 vBSyyVRvux9aFPf5iD5fNaZnwVA/JWMT0PIBaRLOzoHlA/947wqwK/y5H4Cfizt33eSzj
	 j2TvWDlYux4S9GFTy2vPK9cE+fODUr8Ox6zS8odHk0oKKCLSjc5kHWOmzsARrgQ0FD9M0
	 GALtCmTFIUbZ1m98CemN5gCrs5/jHlWo/Mp8UK5Q+Jex/MKYTL213yJ3+7/WI5Cl6vURu
	 Zn0qfH+r0ML/8KWnzOlQskwV7VLO2k19+o1mqHGTQ4vjOMmb0d+2xTRqCh2lKlzDlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=rJ2YmtPuo9J1xAHj3pNEAFrQWg0BDKYr13tHay4d+Wk=;
	b=3hLc/+bsFq98sH6t2sAH+RIEO9av57V8/Sh/fgJTJ9ctzAL5qnddp10rob7WePfJmPUJ
	 mh9z4ggL2M7O17ZY9vRFI0iVHnDKfXXCGQegWHEpws5i10QDrIlX9uxfdY5Xs5I+hqSra
	 nd6K0sYVeFQr1lL/gUSj2ZduhYZSgvH+jC6TGOHfEGKQ9LNeJaUbm6robBP0wRvl7r/VH
	 6GYg0PCQ9ATgliUiAkLHQFxcrCVg1Kge3aQsDw7/Y9ei0yD9YHP/2MngTN6DUj5K+WVEQ
	 ShVzm8xElfT74FHzFtcgsyI/Oa86YyCIWlbTz5vi13xD21tX0g5rdKpcbUkfdIKQr8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4ouN77F;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D908606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 03:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D908606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4ouN77F
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so10745914eec.1
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 19:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798859863; x=1799464663; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJ2YmtPuo9J1xAHj3pNEAFrQWg0BDKYr13tHay4d+Wk=;
        b=v4ouN77F5lp4k5xEma/Pu+5Z2hRH4lurnipfnl3xDtXIv8bkPF1dadIwLDha1MQRA6
         0UfRBJ2EBnOwCfrWltDaUR6tHjBagdAiE77ykUs4Vkq6jGApcAT6hV+zjCJ+dBDmKoYO
         E/szpppducmDP4SN6HEy5cDKWXdWSjKgwQ18HvG12IsXCJyyaTHh4E+r/KnLfKWUd8w/
         hL8V14Sh6fJYw8tfsmzXBxH8c7LxMc8UDL7FTi5k8sz43qGluepbCwfvB9XFA9NQL2xK
         lJNDjNWQO25jIprGf3I3ypUDg7FOns+ZszSWXJKSz1u5fYtAVLJ3WXTw/L/IsfW/dJpi
         dPoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798859863; x=1799464663;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rJ2YmtPuo9J1xAHj3pNEAFrQWg0BDKYr13tHay4d+Wk=;
        b=XvfAAOYjBhu74rvglTrUp+q3e2zy3FiI+1SoRV8+rn3NlixePaIl5GzQVNFAJVLVFe
         5Ub8DTXECCdvMC9zca2wSgf86T5P2TGZl4QzVLiNCbBjuMtgW6UwRuLmBPySBuVL+GAO
         DlVcOBJC1DyzNOuVlXwTHJ7KRrMzXGHR6xKfaT82KBs44Ddj1h0rXYcTYQg6QTOFPG61
         DoYjHJzlXf8+DpeGIgOdokJqXhuqSORf16Ne4wnlFMPonTIm6gLzBT+6RSNEvZJYGfP2
         Amx4YCStueSRL1zSF/rZiAlEpwds0oaH6PcSaduL/PG32KdUfZGIowkzoLRcHp7s6Vmk
         i3hw==
X-Forwarded-Encrypted: i=1; AL+hErF0MucbZ2Xw3LU4LnlMmHfo3MStMK/jKDBi6mrMhNzH66oa61nd5PnT2ceBrzFvNjrtfZdIHgfbW/+1RQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3StNVppd5nbxgowsKAHN4Zd3LogqXnd163GYOtVkSuzVyHD4o
	7cEuoIIOjmBT9UvjRZdX5kEEASnyWf5s6pnyFJ2dYqDrkcrxTwkqiwiw
X-Gm-Gg: AZFdTZeACkMGGExk4wXEBrVurMbmXNmk5FsPDxmlp8fElFUBbdFy3f6NMNlC5q+TkRw
	irVuZbEsJpzeqVu5KXXS807xOSNxe1op3vIm2SDW7TMr1kzeBnffwKWn/FvaElqFEKNcEu/+hwg
	c1aiaVY75GgCysJbv6rHMGCXY1VzoYCnlae6WqymZ4q/TI5T1zlv+H6tYnSl4TNGWFpX69GzxbP
	4uUXHjX8MUoITCOmK3rN/6xWf2h2wGL7SDvru8HZRMGEDDEoQpWf+AyyROfOYGN0vrkkuwH2DFB
	9nSiFD3a0B57hLBTyS8x2ZDeGHvmfKXYHq70i/TSPQWL5648F/QncRvylcOPf1Kb8kHbX7/arnD
	ATNWXEs/CZ7OyN/d5DQytS7gWAJVZJKqLrvWYPGd6JBUo7Bk/Kn3ZPKb7lMecFyBBpeaQnygSl/
	mhoTACEow6HbVa0vUfkFbeEp24TLhkqRyMDdPfVIg09Fq4CN/QN/Nh2dl8P/nbwEk3vcUxD9BTL
	0d8nRrsTTUssklLFaESbOoJQM8t8kA4kW4fJhxg9fJJW9xVr36+OLeSPmCq5Hn6FcvcqilkclVa
	Q8+GCGfHW9rO1ngj+Bs0+EjxJcN/rV/IsF42A0Vk+Ul0AvPANe9g12oYMosnM3iWFqFdk0xp4z9
	f09OEzjof7ZEpVCE=
X-Received: by 2002:a05:693c:2d92:b0:38d:67fe:f53f with SMTP id 5a478bee46e88-38d67fef864mr18286103eec.25.1798859863183;
        Fri, 01 Jan 2027 19:17:43 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:f140:d6db:d93e:6d3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm91618208eec.29.2027.01.01.19.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:17:42 -0800 (PST)
Date: Fri, 01 Jan 2027 19:17:42 -0800
Message-ID: <0b491fde62d0399f01429ef43076f010@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Shawn Shao <shawnq1@163.com>
Cc: guozh23@xiaopeng.com,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: xen-kbdfront: bound the backend producer distance
In-Reply-To: <20261231020417.1225821-1-shawnq1@163.com>
References: <20261231020417.1225821-1-shawnq1@163.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Shawn,

On Thu, Dec 31, 2026 at 02:04:17AM +0000, Shawn Shao wrote:
> The Xen keyboard frontend trusts the backend-provided in_prod counter and
> loops until it catches up with in_cons. Although ring references wrap at
> the ring length, a producer-consumer distance larger than the ring makes
> the IRQ handler process the same slots repeatedly and can keep the guest
> in interrupt context for billions of iterations.
>
> Reject a distance larger than the ring capacity and discard that backlog
> before notifying the backend. Unsigned subtraction preserves valid counter
> wraparound.
>
> Fixes: 4ee36dc08e5c ("xen pvfb: Para-virtual framebuffer, keyboard and pointer driver")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

I do not think this change is needed.

XENKBD_IN_RING_REF() already wraps at XENKBD_IN_RING_LEN, so there is no
out-of-bounds access here, only a potential DoS from a broken or
malicious backend. This is a Xen virtual keyboard and pointer whose
backend already controls user input and can just as easily flood
event-channel IRQs with valid batches of events. Dropping the backlog
and keeping the channel open does not really buy us anything.

Thanks.

-- 
Dmitry
