Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015259;
	b=u3r1k1VQ49w9hGE4PKypQ5nwARbSUbTT2pFjvO+t32Yqf4S2CIqEqRPOj4wUOCA8sWba
	 U4Gyxu+HOiDlf1PZbEypw7/FHuk49zZ6OYu5sXK7ye5isKe2rdC+ri9aJTy83D8R7eIST
	 qITo6mS5h+q9DW9ujZz+CUH96HlK+fTMZkpoI6oUIptPg6t/qHfj+g7ZNZ4Xgys89JCHS
	 QB14dizSszwxnn3EjEsXl1MNEBKD4E6YVradTEwFc0cAxkA9A6NfHii1P0OccY5IyUcee
	 /NoMPo0kTJ425jfFig+z4wjvzNL2itYjDxrYpmwsSAq8bvXiLV+Fztbm+dYYQ34H/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015259;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=OxaL16JvtWhuGf9R3vdwgdB14ZWXBZJxF5QfMyyIZC0=;
	b=iOzgZui98tWK5BBafU1JU3rU5O9qnu2Rc65wMXAj3mn7BQeqkoEEpPzvkoECReR5hygD
	 Dm05DNNSkidhg0sjs0lQzD/6heXEE6zU5+lOVdRQEVAvw6WNldhuSCeAjx91Sa+gQ/2hk
	 q9T6Shpvq6uTY9Xb2pPgNzxaZupE9ELopdcG2zPbvA2N2tZm9XgYe/TchWN28YCNXP3Se
	 6/9fZw+WUSM6TSd9H6PS3veJ5+Mp6HrGuj2g26YC6zCASR4hFzkRIFhSefU23ljwfVHQZ
	 PdeSiohCQgsVxoF0CevsYP6+0tfvp/aBFnvKxYvfdH1ZAoCIc6bFamgUeFhgeC1ktkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iGkzo6Jl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FGWeY1sg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iGkzo6Jl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FGWeY1sg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C91606A31A;
	Fri, 11 Dec 2026 18:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iGkzo6Jl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FGWeY1sg;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iGkzo6Jl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FGWeY1sg
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3F20E1FB97;
	Fri, 11 Dec 2026 18:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797015257; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OxaL16JvtWhuGf9R3vdwgdB14ZWXBZJxF5QfMyyIZC0=;
	b=iGkzo6Jl5l2W/kvUg0dENElfxUSN9bQCOnVGbXnU0qd/yKYB99Q0Z9SIOMzd5Fpgxor5E6
	YoBOP69Ghfr4Z7oovzTVLXtTQZBDlN2+x/MgH6AB5tbpT6WJH3B3+j0i0x5ugttpAjrl+X
	F3oZASwB4/OcCVQC5NXAQZ8kslbwejE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797015257;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OxaL16JvtWhuGf9R3vdwgdB14ZWXBZJxF5QfMyyIZC0=;
	b=FGWeY1sgR66bITHQWvtgnbN6vorz4LsrphVrkrQWbrTcuccV9QilbCJ7I1bMQPQyMkCe+r
	sePmAwAVp/jyJ8BQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=iGkzo6Jl;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=FGWeY1sg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797015257; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OxaL16JvtWhuGf9R3vdwgdB14ZWXBZJxF5QfMyyIZC0=;
	b=iGkzo6Jl5l2W/kvUg0dENElfxUSN9bQCOnVGbXnU0qd/yKYB99Q0Z9SIOMzd5Fpgxor5E6
	YoBOP69Ghfr4Z7oovzTVLXtTQZBDlN2+x/MgH6AB5tbpT6WJH3B3+j0i0x5ugttpAjrl+X
	F3oZASwB4/OcCVQC5NXAQZ8kslbwejE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797015257;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OxaL16JvtWhuGf9R3vdwgdB14ZWXBZJxF5QfMyyIZC0=;
	b=FGWeY1sgR66bITHQWvtgnbN6vorz4LsrphVrkrQWbrTcuccV9QilbCJ7I1bMQPQyMkCe+r
	sePmAwAVp/jyJ8BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C7D9613316;
	Fri, 11 Dec 2026 18:54:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1O/wKNhGHGvjWgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 18:54:16 +0000
Date: Fri, 11 Dec 2026 19:54:16 +0100
Message-ID: <871p7ny7fr.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?KOI8-R?Q?=E1=CE=C4=D2=C5=CA_=E1=CC=C5=CB=D3=C1=CE=C4=D2=CF=D7?=
 <aladex@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	tiwai@suse.com,
	perex@perex.cz,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume ring work
In-Reply-To: <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com>
	<CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
	<87mrqbyiow.wl-tiwai@suse.de>
	<CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3F20E1FB97
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,suse.com,perex.cz,gmail.com,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.01

On Fri, 11 Dec 2026 16:05:29 +0100,
Андрей Александров wrote:
> 
> On Fri, 11 Dec 2026, Takashi Iwai wrote:
> > If that improves the usability, it's acceptable.
> > But, the lack of dB info without TLV is awful for user-space, no? How
> > can user-space adjust the volume properly for a certain level?
> 
> Hi Takashi,
> 
> Thanks for looking at this. You're right about the cost: without the
> TLV, user space can only set a percentage, not a given dB level.
> 
> I left it out because this device has its own volume display, which
> shows the position on the Windows volume scale. Without the TLV,
> PipeWire and PulseAudio map their volume linearly to the control, so
> 50% on the desktop is 50 on the device, as on Windows. With a correct
> TLV they use their own cubic curve: 50% on the desktop becomes -18 dB,
> which the device shows as 30, and turning the ring to 50 gives 67% on
> the desktop. The audio level would be right, but to the user the two
> would look out of sync.
> 
> For this device I think matching numbers matter more than dB info, and
> they would work out of the box. Would you accept it without the TLV,
> with this explained in the commit message? If you still prefer to have
> it, I can add a DB_RANGE TLV for the table and try to solve the display
> mismatch in PipeWire instead.

IMO, the dB info is a must.  Your argument above is biased too much
with the experience on Windows, and that's not always what user
requires.  With dB info, user-space can see and adapt whatever it
should behave.


thanks,

Takashi
