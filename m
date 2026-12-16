Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439362;
	b=23yz8JQuRe3WaQJesbaFtD3vraJoHT8WDJa6FXGiBkA/096GW9YgzYiaHiP6DYAqY/Uf
	 fu57pZ3RfTr+PLxPC3F/2hD1b18YHCFPPW/T9sCSQL4CJrpEIDtydXsOPbo5/r12xUtnq
	 wFFkCScs7V7rBHsu9UWuACoL2leR/FvyuDmtLcHV3j+Ui0dVOt0e7mqPjzINGWechNBx+
	 I6MvvTlkLExQZ7NSdXwIoKdP1UtmpH4+r6dZ+N0eveH0B3IHweJ+vPr8RanpL54yv5VU0
	 qb741E77y8f9RlQPv2IotFCNJxLlQFdq519jVAYae9g8cGxAI3RVRzQDtgayC1fGcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
	b=GjMlwrLLUwNeDCSNqt1H7x4HSKv+e8TIMGb+2ST9lb2/OKJGPnjkFCmNHPAgVYMn9JXi
	 Zdarf2HgDgmg2o9enAeQhlKaqPEcimfYqWh2ZmqTADXvDyrQjiMTLgNJD1nDww1S+CXOH
	 gP92SwPN57kcyqvsgASowHmmUma5y5hGyOcqomObxZtAbUwiLk4gSX6hXJ+LXy9zeLQyv
	 Qeo0+sL5dyQ0R5feyBQ2ORpGx4XVHjhbvimNWYU6ruGcZkhi6VMrvHQfholHLXUtOnvxA
	 mbByQn4xkglwBVU6U9lBfWxPiletGbFBUWIeCcdSXF5yenEWOwM6CJcvIBX5zy9X5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA62606A321
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 16:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA62606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so2911551c88.0
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 08:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439361; x=1798044161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=Dr+VRGcEuwbZJV1/yigD+zoouNmm+nhzT3S1m81tmOwv2RZxas1v9lw2mMtxNhmkdY
         tXS/K3vYAWCU1GCrfNJ/ac2fxEidOGwr8VAX+yX2DwjvBcLqnW0A5JmP/KzoIkI1ISdO
         pbHbmSx00I/LSjXdDXbsTQJGgikjKOYjVQJOVdE2OLW7nFK4Je3nnfycubPH8xVB1Wzx
         7ohqTKtkONO1kvzdwNe+36N7PB7g/fuen/jcu4/BqSk9BeiGfYuil3zI6clU84RqejQV
         uuf//6VWFnpu4ROzGHyQCB+cvkRhacF3BTt0JI3XuJewX79Vpe/U/7oTvpGA4oNCnPYE
         BLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439361; x=1798044161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=z6uwoOwuVLeMv8nSyuuPl/HTWWsbH5GPiy4SnCV+YwgiU7FIn/GYS1H53vHsNIf4/y
         /CRJdzcV7I5/nYnBr+f6Pulvn0bIi3cwEXBPF65cc67E1A9c9lMycICUhY2Vc/P9XIQO
         SqTaLlrOWxQrq9F+5O5SxonHHJs7tTlAzJ5AE38imzRzQC650d7zXT2bIm16YqRSYM+7
         rjZIpaUd/KHcu+lbcSVmpts/kwx3EZbxpYgv/15+h9s2xJCVXVPILPNCXjrxcWIijN3u
         DovvRjoq4zliM7wQZifzxNyCR9iBXWaefzn0qIPXqz3xyf1VTpx+0R94wla0lBYFhV5U
         71gg==
X-Forwarded-Encrypted: i=1; AL+hErHb1bjsGXQTf9MKpwBBu66lrkNQ9HeY4zNbJEM55Iz6YnSDVdEsqDMdSmzuaD9ED4Ktv6KZ9GTJuLpJlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl+BZQQECrwJgVNT1X8nV9W4StnuW/iyuqKjBYK3xZP7GLflka
	8kEDLZ8+Vf1f1vcITI3tQm9DNQj3Yh5Whd13hjsHjsAgEwNYnNo2Ho11mz9BaA==
X-Gm-Gg: AZFdTZfzacSQ1+QxJgBfk4kcO/neI2O8/pZ0JEI5ke4Jw+XGCtt75Gad8PYo8bVkP/S
	+6K97uOiPbQVVvOmdq0cP8pJ7eWKc764yFN1zTZJvzwdnrFsj0w1a8xnMSTnNTJLbj6lGsDqloh
	gMOJEDDUbZP4NQzMKqR3b9CpUv+jTtcETNEf0CrwiYMwcwkYQLudJkaAM80f7qHRPX75krbHCFC
	3+ilxpj7YbbiyfwPZPvWEgX5UL34JwH5m8exQoNovfGz03qlF1dAK+lTfIlgy6I2j/erNiEHHr1
	nxOazO8AtFPu39VzaqpZ0tJAhgKoJqu5RIioSftyDbFIl7dbDZZ+aaxpK4jeMmhSCXoXu+yrUap
	QIrNU+hpMCzAFSVYi6VmTanx+l3vd7d6ir+DI2EG9eUqsV31zG0l0VqS4Bni2vNDgU3+kM08EOD
	aD/2keE67PZb13dQJJbLSgqVWVcGljGZTyT6OFAZYz+6MRxNgFFxMM99SBb5jvdP29IBxJUaddm
	k9SzcISjNi2IqdStYI4FrsmiQEZDXIbB5vtOgkqNhV0qq5vLss9dGr3KEUuhq87m0VQ97zOQYaT
	v2fsWmkE85go4SLj/s5/5ArlJZhSQLWfH5lwElsCGycQSlFngBwHWPkJKsFyJzFqwuqh1yEWDvR
	gnSGt2JwDQHH5s7zD
X-Received: by 2002:a05:7023:e58:10b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b8ed252bf0mr2585062c88.18.1797439360342;
        Wed, 16 Dec 2026 08:42:40 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm11559356c88.6.2026.12.16.08.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:42:39 -0800 (PST)
Date: Wed, 16 Dec 2026 08:42:37 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayK-cabdeW4cXc6n@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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
Content-Disposition: inline
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>

Hi Zixun,

On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > Is this a new bug, or has this always been this way?
> 
> It has been this way since v4.2, with commit 5235552273e6
> ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> kbd_start() injected the VT state into the keyboard being started only.
> That commit routed it through the kbd-* LED triggers, which set the LEDs
> of every keyboard. It has been reported to distributions, for example
> Ubuntu LP #1845214 (2019), but I found no upstream report.

That is not correct. In console mode there is no per-keyboard led state,
they are all synchronized to the VT state (on switch or when explicitly
set). This was working (modulo bugs) way before the transition to using
LED subsystem and LED triggers.

> 
> > How does this work properly under x.org?  Odds are someone would have
> > seen this by now here, right?  What is different to cause this?
> 
> It doesn't work under X.org either; the test below covers both this and
> the latest kernel. The X server, like the Wayland compositors, writes a
> keyboard's LEDs only when its own lock state changes, so nothing puts
> them back. The Ubuntu reporter above saw it under both Xorg and a
> Wayland greeter.
> 
> It goes mostly unnoticed because it needs two things at once: a lock
> state in the session that differs from the VT's (NumLock is off on the
> VT by default, and most sessions leave it off), and a keyboard being
> connected or ungrabbed while it is on. Then the LED is just wrong until
> the next toggle, which looks like flaky hardware. On our production PCs
> it happens all the time: NumLock is on in the session, a remote desktop
> tool creates a uinput keyboard per connection, and the barcode scanner
> application grabs and releases the scanner.

Since Wayland or X want to manage the state of LEDs themselves they need
to manage the whole state and fully restore it when taking the control
back.

The behavior is not a bug, it is a design decision for the VT console.

Thanks.

-- 
Dmitry
