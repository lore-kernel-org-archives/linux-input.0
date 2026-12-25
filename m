Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165216;
	b=2ob62UWCnjGQOrrQ8DPi8+M99ALse4OlACDbGHoFb6DNWpfeqtrWwxqbZVm4J0L39XwD
	 SzB9hsmL+G8twZojd/Cd2cjtRltYPu/fAWMRd5ZjTpKgMoGOTVnpoav41DPHC1PWdEtWr
	 TWdy+LxeKB+N91iZ7tFVErCWQBf4jgNzXuKK4OIhQK9cITveaACKUUqOSCyfEAPSoLNtd
	 9NGpOU4DI85cPcLBwukpfgzL4avDPt9IKzJvG10EGUE10vFJJC2OJnwXHs+1ew1VBB2zw
	 j8Z+AvnmFCqlO5NH4Npu7R/mz1HQ7gD8HD3eOg7MkEtp2MVW5ZOOvI5QiXUVabOJtVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
	b=D6/1nc4+V4B8swm1tcFUZ82VJaJowFImb0e4AAmotFU+E9a1mhivmjAyB5FCgiz2I1I5
	 lrtGcd41KdrmfPBwfFmUkmQjTZ9zVp8HCJMbk/7tTXE3oycSYb916IlJRWBBHX2FOJJKK
	 4azcGum5nFBt6zom9LYy5buK7/1vQFRwcVQcRD8Q4DP+esrtkmlr/Vk11TVdVDJh4GZ6d
	 ntuWIaez/f+zVcW2kqN4zhhl1vEHDuIclqFErpjeKBxsW4gSTaxHRLF3qrDsXRosFi2q5
	 OcOpKlfEtR9x3fJsyIBFblST2UIhlAqU6hHYi3KxLj4rQfWoV3IDjGP7rR13IutglMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 92A14606A322
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3440133eec.0
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798165216; x=1798770016; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=NPE+iOvPkn19Txg16YTn1ARrUJtF1vYm1ra8ujlws82t0EpJ2ECu2pjS2RcUDlXRBR
         iYrPJ2ypBJ6KqhRel4hsUelwfNJx1zMVdvYfeHuakQesydUZqTmETDi0kgiCwCpRnnwI
         VgFc1UjBFaDAA8pXMzl2w9NJ8uNL3a/PoJaQ3snK9UqSMrDhXjyjHcLwRBSZB0pRfKoL
         y8+WmkD1q+pf1xJV89SPMyqsQ9+8fUyzt2xQOnuqZ84UGcfvajx8deAopPDU4yaMA/L2
         kJaIiV13tQZKH6jE4AR7OuXx2TMDTXRiwu5OyG8F6Z6BfzGXM4ZFRclbBgoL/VTzw9Vd
         nF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165216; x=1798770016;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=KIoSPL34q5ZH/LG469XyMBnRBJPgDQ4Ef+NUjfmH2148VZf2YUnitxpMEJ+zYJnz38
         r/vS0Xthrs0NpbTcb6zPgp6tjFPjpARaEvNAUOCBOvy5BhmezP3zBsQcfJ7tCaEoqxJf
         cxrvK6jvcow0QF1AlHam5DYox0/ZuZK3Y69HhdUPpksa8adiJ76XObNw+jHv0BJYGZSh
         9BKbjaFbUy7xjUK7N2yoMUR/Spy5mHGxnVgJJsBiJkOHsly6KASKVjOWQnLLkTAG5jRY
         s2VXp2spdYOEdI66ibEZ0ZL26U2psQueNGOuN7wZuBI3JEpFzxdALhB+GdjZkbgYlqAb
         5JYg==
X-Gm-Message-State: AB4q+uFaG8/GWZzzTiiw8PrrSH2kMz7Ays9UxEtQCDv6pV3RB89ZrktM
	wez7ISaZNc3nq+28kDqonMEpdgv9OZyeDXLt8QW752v6FHz5goTvi7pN
X-Gm-Gg: AZFdTZeo3mN+AqN8WmgYt726MYf5xyl7EsI/GNwBF9XtR05lOrKKklZqt2FL+osrQaq
	7Tm0TsG9xuS1casSGp6E8M1VsWKeH4Bug+ZjZLizbxZW+DHWmEXmPOr9yFD3yirqisoFQg7VhG4
	1ZCatzaMlWoOFNj1QSTOILSxaCMI0dlssyM3gLdn1+leEaU59wlXVbOzLBAlOjD7xaQ0e+rQLCT
	inTOPBkx2K8f2PfbB/oKHTJw2LAvajZ+Q9dpy1dhHA5djE6ZTS1/p0N2oZYNwwhLQ/5pGb9uzDn
	mhafRairg+Dy+wwr22mPirjUTJeVC+pyxhrR4elCeJgHEu2l17AC5GLHpi2fbIf9o0UAovK5W37
	PtK1nfyMQ3404a3iuQR2FdmJiEFvA9+JpCyGYO4StlM1pJM1R4yjCIOPiPg5NQP8Z3OUoiHto6Z
	3DrYkka6hmSuRaLhPxS2TQNiQGQyV670EhxOU0zXH52F1aIc2BU0BM/2MhI7xKka7jBwSiGi5v9
	ZwuK0LHnQloUg19rTlBPw5F5DieukgxYiBNyr4tpWgiPCWh1n7LKkiUaFFjSneWgzPFkrWo15UE
	zonEKNVvwbc8/4tQWOSopfJreygt+hipoyssAB8xs5eYnPKS8Xk3eQfJ8Z+6aJi0VjyazPLjQJ9
	G+lbZlGD6Cgf3+A==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14673526eec.30.1798165215484;
        Thu, 24 Dec 2026 18:20:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm62433701c88.11.2026.12.24.18.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:20:14 -0800 (PST)
Date: Thu, 24 Dec 2026 18:20:14 -0800
Message-ID: <a756e6e6795591a589584304dfa8ba9f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Guido Günther <agx@sigxcpu.org>
Subject: Re: [PATCH RFC 0/3] Input - Tap to wake for FT5452
In-Reply-To: <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
References: <20261104-ft5x06-double-tap-v1-0-5a1bd80449cc@ixit.cz> <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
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

Hi David,

On Fri, Dec 04, 2026 at 11:12:08AM +0100, David Heidelberg wrote:
> On 04/11/2026 13:54, David Heidelberg via B4 Relay wrote:
> > Sending RFC just to validate if this would be the correct approach to
> > implementing the tap toi wake functionality
> > 
> > I've tested this patch, it does wake up the phone.
> > The second assessment is let device shell to react to double-tap input
> > device when phone is only in screen-off mode, thus the second input
> > device to bind to (when touchscreen is in the runtime sleep).
>
> Hello Dmitry,
>
> would you like implementation tap to wake like this or should I figure out 
> something else, or do you have a better approach on your mind?
>
> Your decision early would help, as for full testing is better when compositors 
> can handle this scenario with two input devices (when screen is off, but 
> touchscreen is not suspended yet and need to show unlock screen after double 
> tap, for example).

Sorry for the late reply. I think we should keep these two problems
separate instead of adding a second gesture input device and overloading
close(). When the screen is off while the AP is awake, the AP can
already recognize double-tap or other gestures from normal touch input
and decide what to do.

For waking from system suspend, we do not need to synthesize KEY_WAKEUP,
which also fails if the wake IRQ tries to read gesture registers before
the I2C bus resumes. Standard PM wakeup signaling via
/sys/class/wakeup/, like ChromeOS powerd uses, lets userspace decide
whether that wakeup source should turn the display on or keep it off.

What we do need is a way to tell the controller which gestures should
wake the system when device_may_wakeup() is enabled. If DT maintainers
are OK with describing this in DTS (similar to wakeup-event-action
in gpio-keys), a flat property in touchscreen.yaml such as
"wakeup-gestures" parsed via device_property_*() is cleaner than
event-* child nodes with linux,code and works for ACPI too. Otherwise we
can expose it via sysfs for userspace to configure. When unset,
edt-ft5x06 keeps its current wake-on-any-touch behavior.

Thanks.

-- 
Dmitry
