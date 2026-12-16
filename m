Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440136;
	b=LS11esHpBHkYlqry20P967O7TMCRx/oiEHkK6eAdUup9Vma4Is/zMG1/3ueEKSFLExrS
	 v3hlmeDMsoPpc0dbN+0/Dv11/klNt/wcp/A6mh/Xen8b7gxUwXuvnsGquIkGsMQhI5yoL
	 dpF4FVMGiHk+r4ODSZeZSHb5vDGiYf5mdso9zvA0b52ScNMJEVu+12SRliUtq7OG9INHe
	 Cl+i91KlZNPYOd0flSl1JSKNXgKYuxViz+rl/4fdfNIXVx/bFuM85aCZGqCwf1vDIgnKH
	 XR7O82NhHuYHWCrJI36c9ZEtywPqZ9Blg1Hz4CHC/FjO1sQJ49AVQrqbPjdrSvZw+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
	b=p2WAsghjZpn4T/bsRkuFe1QmFVNoh2Zm+NQhh5gI01gxjsc1eUiJZwolfEFGkPRlXFAR
	 YM7ADUTaIwLrq3+lFneR0iNFiOmUinh2G4WTcLeB4n0MRmfKklXMbnS7FjWW3N6mlxtvr
	 UNa5RmnvGKxnjnATA0A5tO+HlWUPceMaCfMVchu6RxaIL5q0h3CC38pj6QVmhU0ENPz/K
	 StEam6i6TdyvJt3FEVgr43RIBEm/l2qGdFNyMUIaSUqV3ywzqsaK2Bbquj2v0lWH2cQJK
	 AfLQc6xXTy2lXKE3lGgjdkzxdF6UtRDt14TjlNwArjNYe4U2A26g2YayyNgE2QpO1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rfEu/QTE";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1795B606A329
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 16:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1795B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfEu/QTE
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2833958c88.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 08:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440135; x=1798044935; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
        b=rfEu/QTEDIDLbqbUDVVewZBh0Lfet4QLCyVdev9t4mMe3uOiv+S2rtwYcrESGKwxQV
         HkmnQrwRgHNND9+Om7MxwfhM7jBJ4IjruXgl1vpq67BtIf6hRopVLG9pylSDY5pYqMrU
         yIWpB3PFy4V2913yuBslL5eUdjWassoBI6MHAs4QGtb+jI1Nchw+r0SEz7MZoSRB9l02
         XAsZw5K6xzvs6R+vgioVdpIVG4ojcQaFQGW86SsgrG8k1dCOK6/bPcsQUUPakN4x91MM
         NfyDX3W/5Rf+Z9YNZNZ6hbBrFD+3XhmsuqMla70UZdR9pbGjVmy7F75U0vVTutm3paLa
         D4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440135; x=1798044935;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
        b=bej9ycbALMHLFR4tahOZjZCdmTplNGb19wne4pxmqkywL/Uf6FnkObCXVWqIrvrRm9
         TKL9sWtokRorbYV6i6pi+PH3fFjICptc/AbwpGRDmjTV+Uak9H+tNfMsl0Tis6JVXSpV
         C2nE0trZr7TE1Hrn4sCFpnAOViSVlYmX4m6abE1lg/kE5Tp4QBnZP5LLT58z3bfpYLpS
         43KdaCeUe2iqa/DXSq73Ejch3BItfU/INkH578gKQtPioH5gQ4NsfKlgfXFW6CnNYPdT
         MQkzEoJ0lmwfpdBGacsGglzrwVzHc93tOYhODGks5K8sa3XFJUgQCUIrJXveZT/vpRoD
         osQA==
X-Forwarded-Encrypted: i=1; AL+hErGafMQ7iO4unZ1OLlANvzkE6o4QOPzGaq4D0bSIvRfUtqGo3Los41NEzM1+jNJVnfNzJ1gg110ekXNyoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlvKoJ9DK0O0EqUIoLJ6lRXt6/3vJ6EngwfWXWsgaiRYT9gnvh
	3IvY0TxnDyyvr+bolsXSB9PKT1dfHxdj+lDR1tKgW3baj7SnjBh1PqUT
X-Gm-Gg: AZFdTZe4ZQJ154H6v9F/IxkxNIrhbyGRy9dhkKzbOOpc+UHWjEGSiNqfh6C82IFkw4O
	fuRNWtGUchm+7HlPbQkoAfkvxt7F/VauHplhMyrdY+srDtxzCjczq6NC79zUfD7RyJvm9uNyhng
	nJTPUlyyj10oMzssKNX48hXmpfW3A1eXxXLXeTmtwuM0WseYdcv8ZqdYOkxEp8dTpoEVz/lZzMB
	LlTnWWBNPcbuumIbblxaxAB8VEwZhSMl2d7uatRNrKhNkG80/Hf290KNHvmoBFWbDY0PK4aSh4q
	XGjui/NRwPDX5zkUE+3f+N8DfSwQMm7PBc0v+tDh3Ay8F2s5qSnTgHXgBbScCWHENfO3EysjX0V
	8YzqVaGsp3Vxjl85o/+tYiMg58J/iQfBEhnwVXZEm1qIKgNpo8FVR1x0GCBBvUEiEba8AG2rxOL
	0YQYHL5FBU7uv5xLHDOrCdGI3hHhpeH2G/7G0CCXgq+E304shlZhUv1xw1kHVYZerRWSbQAlFx2
	BOIB1c5yFoUb1qYbU/AeYW5AAsLJ+wchQLnyLEj05tPQDewWio9YbMsGXidky9qam0SpFag7AJz
	D2oLusZpvCdB0FYuTQ2Mk6xo0r+ESgqSjvQI06jqx8tBOvBDxUc+EsRSDPeLsBTifgqPYk4eKqk
	jJ6zPKHdyELLXIz/e
X-Received: by 2002:a05:7022:28b:10b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1b8ebb09c0amr2806783c88.15.1797440134900;
        Wed, 16 Dec 2026 08:55:34 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:aebb:3d9a:cefc:f825])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm12068642c88.7.2026.12.16.08.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:55:34 -0800 (PST)
Date: Wed, 16 Dec 2026 08:55:31 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayLBOfO01IvIcyfv@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com>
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
In-Reply-To: <ayK-cabdeW4cXc6n@google.com>

On Wed, Dec 16, 2026 at 08:42:37AM -0800, Dmitry Torokhov wrote:
> Hi Zixun,
> 
> On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> > On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > > Is this a new bug, or has this always been this way?
> > 
> > It has been this way since v4.2, with commit 5235552273e6
> > ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> > kbd_start() injected the VT state into the keyboard being started only.
> > That commit routed it through the kbd-* LED triggers, which set the LEDs
> > of every keyboard. It has been reported to distributions, for example
> > Ubuntu LP #1845214 (2019), but I found no upstream report.
> 
> That is not correct. In console mode there is no per-keyboard led state,
> they are all synchronized to the VT state (on switch or when explicitly
> set). This was working (modulo bugs) way before the transition to using
> LED subsystem and LED triggers.
> 
> > 
> > > How does this work properly under x.org?  Odds are someone would have
> > > seen this by now here, right?  What is different to cause this?
> > 
> > It doesn't work under X.org either; the test below covers both this and
> > the latest kernel. The X server, like the Wayland compositors, writes a
> > keyboard's LEDs only when its own lock state changes, so nothing puts
> > them back. The Ubuntu reporter above saw it under both Xorg and a
> > Wayland greeter.
> > 
> > It goes mostly unnoticed because it needs two things at once: a lock
> > state in the session that differs from the VT's (NumLock is off on the
> > VT by default, and most sessions leave it off), and a keyboard being
> > connected or ungrabbed while it is on. Then the LED is just wrong until
> > the next toggle, which looks like flaky hardware. On our production PCs
> > it happens all the time: NumLock is on in the session, a remote desktop
> > tool creates a uinput keyboard per connection, and the barcode scanner
> > application grabs and releases the scanner.
> 
> Since Wayland or X want to manage the state of LEDs themselves they need
> to manage the whole state and fully restore it when taking the control
> back.
> 
> The behavior is not a bug, it is a design decision for the VT console.

What we might need however is to suppress setting LED state when in
K_OFF mode so we do not disturb other parties.

Thanks.

-- 
Dmitry
