Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085473;
	b=cAZ2rYvBr5//5BsgAtaWhanIYyv4caCQ7BPYk5Bp0zdZASSZAdAOeOlzhCfNWa6M3nKN
	 iNjUZHJPSUt6NAT96QWHRm8UDONRNYgK4XiZ8qWbr4IYgPS6uvoUNX+wVoIyXWk9rLW43
	 di8VAI35i2flW1UWp+5hkijN6ue/k+/TAJLWGue5LfdgNmzN0x6wNOC2iKjw+hW6WYmyp
	 6NfmzfsnYwGS7ocbS0/eU7CElfAmao9BKUEC5fLdfLzp+7mbT3xq5AZ4btRkd9zGtdLUv
	 4tMfKT4lpm/jxLXW8h9OCkUwO1KR9GWkjdpEib9Vlw5Zp+Ktf2KNTWU46ubSKnRhNtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085473;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=5n6M7/WAFLWOPicaFG66egeik7N6VwR0hDbrzrGvIno=;
	b=Zq2sjrBLnTX0KUb3Mhv/wIGIiZz7ZkZFFBNLMIlCvDxRsHo8wASepgrCiWPtiKQLaxA6
	 Enc1Z0TV/QtgRpbVXq7yntNNj8Avy562fOWPaRf0wba2BOb4EeKgQfOiSBZYLvHhUoXhY
	 7ziWZJODcsGcTQzkvCv4c+vE7cInpgEnpAS2rLMeVgM/vtr7haJCGk3GmO/ihsIT5HL2F
	 0qNA8WKoUlXbgoJ5igiVmH7gP6PDQodj0Z2XqwkFK95uDrTv6TEvAHtCwG5d2sp6XURtD
	 F7FuMZ6bBe5tbgFTkBfE4MAuPRAjQo0iC/7n8HdmYSymffQt0Z0Fe0iwOJ0/bX+Y4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jaNgynMq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SiTFwzD0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jaNgynMq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SiTFwzD0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A32606A327;
	Sat, 12 Dec 2026 14:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jaNgynMq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SiTFwzD0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jaNgynMq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SiTFwzD0
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5BE2D1F832;
	Sat, 12 Dec 2026 14:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5n6M7/WAFLWOPicaFG66egeik7N6VwR0hDbrzrGvIno=;
	b=jaNgynMqCBRfXX3ftTWJNesX7uwzdovsuxeTUBMe74PXU+Xa2wqI3RGlKvGp4X6dXLbtcV
	nJc17/FsLH8N2ytK8LcAmYzuNYN3ddUrV37t+KF2guaLSnb7RtM+fAJt4KGbZh7DU0gB+H
	JoHfiOXOx53Q9CQ3seApk3RoezSEBwE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5n6M7/WAFLWOPicaFG66egeik7N6VwR0hDbrzrGvIno=;
	b=SiTFwzD0KqpMNY3N590NcAYgqgQT/rS27LT4xjTRPqj/Y1simQ7+f/+OqET3sdvh5jQb8d
	qq5W5cfyC9Bx4xDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5n6M7/WAFLWOPicaFG66egeik7N6VwR0hDbrzrGvIno=;
	b=jaNgynMqCBRfXX3ftTWJNesX7uwzdovsuxeTUBMe74PXU+Xa2wqI3RGlKvGp4X6dXLbtcV
	nJc17/FsLH8N2ytK8LcAmYzuNYN3ddUrV37t+KF2guaLSnb7RtM+fAJt4KGbZh7DU0gB+H
	JoHfiOXOx53Q9CQ3seApk3RoezSEBwE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5n6M7/WAFLWOPicaFG66egeik7N6VwR0hDbrzrGvIno=;
	b=SiTFwzD0KqpMNY3N590NcAYgqgQT/rS27LT4xjTRPqj/Y1simQ7+f/+OqET3sdvh5jQb8d
	qq5W5cfyC9Bx4xDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D81A5134B1;
	Sat, 12 Dec 2026 14:24:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id bgvqKR5ZHWskTAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:24:30 +0000
Date: Sat, 12 Dec 2026 15:24:30 +0100
Message-ID: <87a4mawp9d.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: aladex@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/3] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume ring work
In-Reply-To: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
References: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Score: -10.80
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmail.com,vger.kernel.org];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 

On Sat, 12 Dec 2026 11:12:09 +0100,
Andrei Aleksandrov via B4 Relay wrote:
> 
> The volume ring of the EPOS / Sennheiser GSX 1000 v2 has never worked on
> Linux: turning it makes the volume oscillate or run down, and the usual
> workaround is to disable it with a hwdb rule [1][2][3]. This series makes
> it behave as on Windows, based on USB captures of the Windows inbox
> driver (usbaudio.sys + HID, there is no vendor driver):
> 
> - the ring sends HID Vol+/Vol- until the volume the host writes to FU 12
>   matches the ring position, and compares it with 1/256 dB precision;
> - Windows writes fractional dB values from its 0..100 % scale to
>   channels 1 and 2 of FU 12, in 2 % steps per ring detent.
> 
> Patch 1 renames the DualSense input handle connect/disconnect helpers
> so the GSX quirk can share them. Patch 2 replaces the 1 dB FU 12 volume
> with a 0..100 control that writes the exact values measured from
> Windows, with a DB_RANGE TLV fitted to them. Patch 3 answers the ring's
> Vol+/Vol- in the driver with the Windows step: an input handler with a
> .filter callback swallows KEY_VOLUMEUP/KEY_VOLUMEDOWN from this card's
> own HID interface only.
> 
> With the TLV, PipeWire and PulseAudio map their volume through the dB
> curve, so the desktop percent differs from the number on the device
> display (50 on the device shows as 67 %). I'll propose a udev rule to
> PipeWire that sets ACP_IGNORE_DB for this device; with that rule the two
> match, tested here.
> 
> Only 1395:00b1 is enabled. The GSX 1000 v1 (005e, 00a0) and GSX 1200
> (005f, 00a1) are likely similar, but I have no captures of them.
> 
> The captures, their decoding and a DKMS package of the same code (in
> use on 7.3) are at https://github.com/Aladex/epos-gsx.
> 
> Disclosure: the reverse engineering and these patches were prepared with
> the help of an AI coding assistant. I reviewed the code, and I tested it
> on my own device; the captures are from my hardware.
> 
> [1] https://bugs.launchpad.net/bugs/1821496
> [2] https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3714
> [3] https://github.com/evilphish/sennheiser-gsx-1000
> 
> Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
