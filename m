Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000675;
	b=DgRyS1jZn/PsSAduvHDy1bq1a/8qjCsMKNf8WHthC5AzX85llwcT4+Lkj6DBqlPf5kQ7
	 HMltxunW6hiYOIR8qDvMf35kB8BeABT/U9C19Il2HwxEsmXpavkoJOr5V8NyT0lEsSff8
	 fcA2gZxQwTtAz1ahriyKgBW/tmJECKz9UmKNj9HoABm9wcrk3L1P1meWmxZ3aU3UMn9/8
	 4NznTUI/OBOqevS04+//Qljgq2jUYxdnO80m6CIj/WuDPAH9NTL64CjgTe3WgtBjlLv2U
	 whLEWzxwByyOGoBoN6NY2KcCFZJzmEmS4ziAo5Ig68Cvy5UY+a4TwbtorTclseMurGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000675;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=xgBYfuqzHjABqqgERrdFmWaExt9tcqnjdIzYbabi4jY=;
	b=wAHcwp+3LBjdABYGTPT4tpUwcgHwBvKdS75TeAkFXW6qAeGbve8QoX2hPdDjTbBovDDU
	 3NjhAm+wjwpDNsz/PMQaz9E/fR2wAAuYzCoCweFRda0LD6VaqxHB9deP5CPE+xGayG/PK
	 3bwFI1MQZCB65vM2uL5tR/ypNocAoaJrhohdFuSFverux6hom0+5AT1LJBtfk5U7Stlch
	 nYnxSwLwuaCryHBDuxirBlPqQHFYQJySomx+nSKi/TI2Seain0sS8FhjiuNy6KmIgRdbi
	 vvgneNSH0nvFmEYoFJ1GQmyNWM+V+B0Nc86fpDlWs7hveOnfzKNJ+brfS21jf1/ERvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="N/mTXzuN";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iRcbjFp5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="N/mTXzuN";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iRcbjFp5;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FC3606A31A;
	Fri, 11 Dec 2026 14:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N/mTXzuN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iRcbjFp5;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N/mTXzuN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iRcbjFp5
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0A91621EDF;
	Fri, 11 Dec 2026 14:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797000672; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xgBYfuqzHjABqqgERrdFmWaExt9tcqnjdIzYbabi4jY=;
	b=N/mTXzuNkJ0b0A/zWgpHx3ZJJISk9mtiYrmW+WtJR40VtpG/VpJJU9aheEhwe4FnAnh50Y
	XiwmiQ/Eak52d91SdDeT+EwctnJgPoVdX67G3p6O2VL8KTgq03QgMyOUMsSqQPLdbSHauM
	I1kuA5z8Lts859MU3c4mIg0cwUTYw9k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797000672;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xgBYfuqzHjABqqgERrdFmWaExt9tcqnjdIzYbabi4jY=;
	b=iRcbjFp5WdlmgBeYQRipsD2e84poEi3X1l3BOrK6N/SQA5peTC3R8UALEbXPBcr2A1ENlY
	s9Jih4sUGUf+XcAg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="N/mTXzuN";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=iRcbjFp5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797000672; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xgBYfuqzHjABqqgERrdFmWaExt9tcqnjdIzYbabi4jY=;
	b=N/mTXzuNkJ0b0A/zWgpHx3ZJJISk9mtiYrmW+WtJR40VtpG/VpJJU9aheEhwe4FnAnh50Y
	XiwmiQ/Eak52d91SdDeT+EwctnJgPoVdX67G3p6O2VL8KTgq03QgMyOUMsSqQPLdbSHauM
	I1kuA5z8Lts859MU3c4mIg0cwUTYw9k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797000672;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xgBYfuqzHjABqqgERrdFmWaExt9tcqnjdIzYbabi4jY=;
	b=iRcbjFp5WdlmgBeYQRipsD2e84poEi3X1l3BOrK6N/SQA5peTC3R8UALEbXPBcr2A1ENlY
	s9Jih4sUGUf+XcAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A2027134B2;
	Fri, 11 Dec 2026 14:51:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id byzSHd8NHGvoIAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 14:51:11 +0000
Date: Fri, 11 Dec 2026 15:51:11 +0100
Message-ID: <87mrqbyiow.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?KOI8-R?Q?=E1=CE=C4=D2=C5=CA_=E1=CC=C5=CB=D3=C1=CE=C4=D2=CF=D7?=
 <aladex@gmail.com>
Cc: tiwai@suse.com,
	perex@perex.cz,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume ring work
In-Reply-To: <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com>
	<CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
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
X-Spamd-Result: default: False [-11.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,gmail.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[launchpad.net:url,msgid.link:url,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,gitlab.freedesktop.org:url]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 0A91621EDF
X-Spam-Flag: NO

On Fri, 11 Dec 2026 10:43:45 +0100,
áÎÄÒÅÊ áÌÅËÓÁÎÄÒÏ× wrote:
> 
> 
> Hi Takashi, Jaroslav,
> 
> Gentle ping on this series. I would mostly like to know whether the
> overall approach is acceptable: a 0..100 control without TLV, and
> handling the ring in the driver through an input filter. If it is,
> I'll send a non-RFC version.

If that improves the usability, it's acceptable.
But, the lack of dB info without TLV is awful for user-space, no?  How
can user-space adjust the volume properly for a certain level?


thanks,

Takashi

> 
> Thanks,
> Andrei
> 
> On Fri, Nov 27, 2026 08:38 AM, Andrei Aleksandrov via B4 Relay <
> devnull+aladex.gmail.com@kernel.org> wrote:
> 
>     The volume ring of the EPOS / Sennheiser GSX 1000 v2 has never worked on
>     Linux: turning it makes the volume oscillate or run down, and the usual
>     workaround is to disable it with a hwdb rule [1][2][3]. This series makes
>     it behave as on Windows, based on USB captures of the Windows inbox
>     driver (usbaudio.sys + HID, there is no vendor driver):
>    
>     - the ring sends HID Vol+/Vol- until the volume the host writes to FU 12
>     š matches the ring position, and compares it with 1/256 dB precision;
>     - Windows writes fractional dB values from its 0..100 % scale to
>     š channels 1 and 2 of FU 12, in 2 % steps per ring detent.
>    
>     Patch 1 replaces the 1 dB FU 12 volume with a 0..100 control that writes
>     the exact values measured from Windows. Patch 2 answers the ring's
>     Vol+/Vol- in the driver with the Windows step.
>    
>     This is an RFC because of two design choices I would like your opinion
>     on:
>    
>     1. The new control has no dB TLV, on purpose: with a TLV, PipeWire and
>     š šPulseAudio map their volume through the dB curve, and the number on
>     š šthe device display no longer matches the desktop percent. Without it
>     š šthey map linearly onto the 101 steps and the display matches, as on
>     š šWindows. Would you prefer a TLV (e.g. a DB_RANGE over the table)
>     š šinstead, accepting the display mismatch?
>    
>     2. Patch 2 registers an input handler with a .filter callback that
>     š šswallows KEY_VOLUMEUP/KEY_VOLUMEDOWN from this card's own HID
>     š šinterface. Subscribing to HID input from mixer_quirks.c has a
>     š šprecedent (the DualSense jack detection), filtering does not. Is this
>     š šacceptable in snd-usb-audio, should it be optional (a module
>     š šparameter), or would you rather see it done elsewhere?
>    
>     Only 1395:00b1 is enabled. The GSX 1000 v1 (005e, 00a0) and GSX 1200
>     (005f, 00a1) are likely similar, but I have no captures of them.
>    
>     The captures, their decoding and a DKMS package of the same code (in
>     use on 7.3) are at https://github.com/Aladex/epos-gsx.
>    
>     Disclosure: the reverse engineering and these patches were prepared with
>     the help of an AI coding assistant. I reviewed the code, and I tested it
>     on my own device; the captures are from my hardware.
>    
>     [1] https://bugs.launchpad.net/bugs/1821496
>     [2] https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3714
>     [3] https://github.com/evilphish/sennheiser-gsx-1000
>    
>     Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>
>     ---
>     Changes in v2:
>     - Take the snd_usb_lock reference before vol->lock everywhere: taking it
>     š under vol->lock could autoresume the device, and the resume callback
>     š takes vol->lock (self-deadlock). Reported by the Sashiko AI review.
>     š Tested by forcing the device into runtime suspend and setting the
>     š volume from it.
>     - Link to v1: https://patch.msgid.link/20261127-gsx1000-v1-0-833554c37b82@
>     gmail.com
>    
>     ---
>     Andrei Aleksandrov (2):
>     š š š ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2
>     š š š ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the
>     driver
>    
>     šsound/usb/mixer_maps.cš š|š 11 ++
>     šsound/usb/mixer_quirks.c | 355 ++++++++++++++++++++++++++++++
>     +++++++++++++++++
>     š2 files changed, 366 insertions(+)
>     ---
>     base-commit: 486060b97284c95384744f030706f89e1980a46e
>     change-id: 20261127-gsx1000-950f29774080
>    
>     Best regards,
>     --š
>     Andrei Aleksandrov <aladex@gmail.com>
> 
