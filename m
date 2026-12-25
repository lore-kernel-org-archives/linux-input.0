Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204290;
	b=T6d9tg3vKcX5aWOtfw8d3r25I8CEv9zr2hKAzw4eRu4RFrGm1bVI1bduCupnLPP7zp1T
	 v4ss5dmAdCy4N0gUhvZIeF2gLqAC9VQSN5q5JcvrpLCWg+bX8ixFPmoErWSmqvH/YnhQh
	 re6HB3P5d0f9ilrqtfHyAPpqz0c2paA11kSwsrZU/7LaVvvGv8Vt0RImCAILyLhuyZHou
	 G7hLLaJCbEDb4bi+Osecp+jBOLhL0VWcJmGXPOOXREfMb6rkItA6npZP/vy6kl6yZ9kzY
	 FG/CR8G+CRGW1VOuyy7+yVdKAl0yHSrD8HMN2GvXtxM5Xyq/oi9WmCorCl3ksFw+LGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
	b=ZO2o0XIgarxqdVUmC/gEaW5wFKKaS4O3mUMETEn4qZewCib0PT58JPjaqfA9O2aTqYbK
	 1BTtd5RTXs8RdHiMC9H2wiZEwR8TpSW6PfRcSHSDlNIUqKCfyFP1gt6g4x4yjvzxHMIU8
	 dLwRB8O0SDhBBk+9pM6/IrtzzSuhec9M/y9Qd/hEul0PyjLsXgdzDKqw8PH4AwbVOkfpT
	 +GbqtOopFZImRbfJzck96OK+R4xiNG/Wjqfmd3L2G1M/NAhofhco+1OjwgWUs6py+w6sV
	 uU0yzw4W0Pm1NwjJGmIrqrmAWIuAco1zp54ACxbx0nPwroujI7CJJ2kTZSl1b3SthBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE8DPSgf;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25CC606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 13:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE8DPSgf
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so4631792eec.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 05:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798204289; x=1798809089; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
        b=zE8DPSgf02AVzfTWHqLCTItxp7H1FGIYOL0lkTk1lc0VxIdcTnsIfWjSCgMCxACZ9M
         gY+/ox4DpJcZbui6L2OiNwxBkW1Z3HEa9KRYn9EMmANiwzFQZo3lhRbssQ3LGhlRi3mE
         neT/wYkaifM5UJvUiaBWd0h//cSpDKRfwRedrsP6vqvgwd/OXISpu3jVi8aEnOvF6X2u
         lRulick5umZ/rkaG4NlWgGxW1KPrlXjda+Y1MGRCmSH98L5av/9UdW6xyikIqsfgUlEn
         C1GTqDHkeaPN66xAVpEmkAXh9Gszfl2B1jipQ3bujZdp+A9Qjh9DHAPwp5Zx5PNqlRyl
         Ning==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204289; x=1798809089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
        b=v5TOWiIoFJtQnEo6i7wCKOaYCQtBlJN/pZIqlKEnwCbK9+cPHEHe99ujVnRJUnemUr
         S5izcwC+ymFORpDGijUpF8xFJATcX7mTuvWJeM3DbXZZ+BQNO8GDwyet0SCSeNGj5Adv
         7X/sDt3IizxVv++7JLTzKcb93lwJzMiUTneW/wJNUwN38piTznEpox7fASAYoorqA3U5
         CtqDsKmr/yZeMRgCKKvvL0udTJSULhw9VXzHTTrVFJM2DruBsZexFyFPJSJYeClV/19H
         6FrhKAXdApZkDmZ/U/DxCVVed+CNrPzDF21190lIlCZMc5LBeIRePsB4z4j1u6BtPMRW
         ftgQ==
X-Forwarded-Encrypted: i=1; AL+hErGCWgvOSfhbJwjrL8REsuIqLBwtU85tex6nNC33QbPiwR+Rsfx4xilXXSr2Ir/gN9P+vDSJK364voDMOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOTmrX7OSNy3ttoegYvcCHE1rsB8K8mEaL0ovJsB1TuT7thtow
	ZbweuBoAycqsjKF2uSuG0ticFluIaJNRWsFLBjrykGvNL6BmS/KoWXoy
X-Gm-Gg: AZFdTZcHXOppT2jsVJABxFwFCNZ5Q81ULAZy8Z1z4O5aMa73hmX7+FCrRJl91nYq/Kc
	3kHbUxlfnTUB6/2CW4e8OVD6nCcRNPe2ejdnXiuWD3MKJzIvwEbyFq3ZpBweDJHDpq+SwpP11u5
	ECq5Nzv+eYliUd/iBj4Lis9a9PbCE4a+rtwo2l9S7ZH4NFJljg8xypLV45bD5XA0gTkKDIMi+KQ
	1GvpfwwHVMGRk+cOMoXvWcB8hfkj4PCAI3czcilqzj9SMBi0LZRuwpw/U05Ndm6ix8/LEmJsQTJ
	xBEypJ0DL6eVEHjZ0XDrYSWLumrHZF5kbB6UaJzH+mC4c+JPD48bOTkTx2Tw3Qksxk/aEle3YIR
	T+vd83JnWmXOWrGer/B4t+A/ccQEWLtwCBvN9G1tF4W0D7QRf/nUQDrYnnV0GN1hvgA3awehCJB
	5flzE7HhkehOF3PTdDPahTaaHT1dIpvdmZ4zVWWlCJLSt7NVormY8dHdnsO3O2CB7pOyqjIGScD
	M+sFOX3izf8dUMSnMI2TmpfHGvlP6SjHDrSeS8N4f2VoqZ1bz0zOEAeEI6PJH3RALEleE4k2bfV
	FJcj+Bx1GChlY1DvmrqGLKfCt5kuhY25B6aV6LxXbt0Qhxyw
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr18209182eec.1.1798204288933;
        Fri, 25 Dec 2026 05:11:28 -0800 (PST)
Received: from localhost ([154.21.93.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm63460056eec.26.2026.12.25.05.11.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:11:28 -0800 (PST)
Date: Fri, 25 Dec 2026 21:11:25 +0800
From: Yao Yuan <yaoyuan0329os@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	yaoyuan@linux.alibaba.com, Vishnu Sankar <vishnuocv@gmail.com>, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <ay5qSc_ue4fGx0rF@sapienza>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com>
 <ayvCnJqhvauuU9Jm@sapienza>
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
In-Reply-To: <ayvCnJqhvauuU9Jm@sapienza>

On Wed, Dec 23, 2026 at 08:54:52PM +0800, Yao Yuan wrote:
> On Sun, Dec 20, 2026 at 10:05:11PM -0800, Dmitry Torokhov wrote:
> > Hi Malte,
> >
> > On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> > > On 7.3.7:
> > >
> > >      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> > >      input: PS/2 Logitech Mouse
> > >
> > > On 7.3.8:
> > >
> > >      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1,
> > > buttons: 3/3
> > >      input: TPPS/2 JYT_NDT TrackPoint
> > >
> > > After an affected resume, the kernel repeatedly reports:
> > >
> > >      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> > > synchronization, throwing 2 bytes away.
> > >      psmouse serio1: resync failed, issuing reconnect request
> > >
> > > Unbinding and rebinding the device restores full functionality:
> > >
> > >      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
> > >      sleep 1
> > >      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
> > ...
> > > I'm happy to provide additional logs or perform targeted tests.
> >
> > On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
> > reconnect handler, so every resume went through psmouse_reset() and
> > psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
> > which does not reset or disable the device before issuing TrackPoint
> > commands (and skips trackpoint_power_on_reset() on non-IBM variants).
> > That would also explain why resync-triggered reconnects stay stuck while
> > unbinding and rebinding recovers it.
> >
> > Could you please capture a dmesg log with i8042.debug=1 across a failing
> > s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
> > can also toggle it at runtime via /sys/module/i8042/parameters/debug.
> >
> > If you can build a test kernel, could you also give the patch below a
> > spin and let us know if resetting the device in trackpoint_reconnect()
> > fixes it?
>
> Sorry for late reply.
>
> In my side (Thinkpad X14 Gen1) the trackpoint works well after s2idle, but after dmesg
> I can find below log
>
>
> [12271.402262] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
> [117354.368243] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
> [291689.035698] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
>
> in total 220 s2idle:
>
> dmesg | grep -i s2idle | wc
>     220    1542   11854
>
> about ~1% rate in total 220 s2idle.
>
> Let me also apply your below patch to have a try, but due to the low rate I need
> more time to stabilize the result.

After 5000 s2idle testing:
idle 5 seconds -> s2idle -> wakeup after 10 seconds -> goto idle 5 seconds

I got one time

psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.

w/ below psmouse_reset(psmouse) patch applied

>
> >
> > Thanks.
> >
> > diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
> > --- a/drivers/input/mouse/trackpoint.c
> > +++ b/drivers/input/mouse/trackpoint.c
> > @@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
> >  	int error;
> >  	bool was_reset;
> >
> > +	psmouse_reset(psmouse);
> > +
> >  	error = trackpoint_start_protocol(psmouse, NULL, NULL);
> >  	if (error)
> >  		return error;
> >
> > --
> > Dmitry
