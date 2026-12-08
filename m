Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739153;
	b=UUfiYpBz0kTgAgXug2kGbYIYOwrT24eyEY60KvD31eB3zHZ32l5k5cyM0qfwLBL3UnRr
	 WHrdGKHk90kAc8r6+WmOGc0G5CvrSf8HEvxo4qgO0riOSRTtWwXjtJ/bcbw799Uu8OoEv
	 PdF8Bmp9bUcSX1QwTWI4jfFOXwHqmJtB4bpuCbiMRPUOxHRUVRmJv8ClykiMKIBfsRGVo
	 HZlhC5OQ7N805mU5GGc7cFm3KL9jADZ2rjCogJYfkwsEbLdIg/cXTRtf71noFe1Jj4DPy
	 82tsrKQRdlbi6T2cOZybuSFFKwIbojTn0yAYOoxm+99R7LJbvYZOXqknZBbdNLqk56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739153;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=p9TMHMRczeVMvmwrlaRP+BMU87GRBSum2ylV5qGOS24=;
	b=RSuMKi11Yl8p/T15QYydyF2MDWs5o8wGGyvEcN6VfDagPoD/Cql0yt6p3J/forBa3tBy
	 9tEzwFs0lBkr3QZsEbDYX+oEPVWi++jycEqX6ruNjg06x85MF+n4/a9pM4T4bLHYdqIf8
	 ruAWlNiu0oWS/RIxP/xfRWheNWEfqZQscLvhNfm7dCMF4Lt6GiM+91Zt3lMaQm0m2gXXm
	 R3JF2331ogGWv6kirjwqvC672bwE+qo+xG5y2xJXLFKMUeToCPrAzxpdEDBK1XP8ZWYwU
	 iH13k4/8EUwegJK5DezC3vSHz6NFqXJKoTp85/wtZRosYIOKMfUdltcYDvNBSRpapig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=stWcb2xN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C3G7JU17;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cRnQ54Zp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AT79++vf;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544F2606A685;
	Tue,  8 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544F2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=stWcb2xN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C3G7JU17;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cRnQ54Zp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AT79++vf
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 50D5B1FF52;
	Tue,  8 Dec 2026 14:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739151; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p9TMHMRczeVMvmwrlaRP+BMU87GRBSum2ylV5qGOS24=;
	b=stWcb2xNSt63iLs5Bm3XOt4Jfh5ri4iwYxUY6N1dE6jYEvtFHv1dto9EiZF9OmcAHyIJYO
	R5sJ411ZPwdioMmbqlxDNKKJHPtCIbtBDGaNWVER3NMoZtBy7l78Ll0lEIEsMe/rJTE/2c
	hNTO+a/hVydQrFTgdcKaX73D38hNJMA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739151;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p9TMHMRczeVMvmwrlaRP+BMU87GRBSum2ylV5qGOS24=;
	b=C3G7JU17Yv4e5gA7K4GWlgmTQvd3NSxRDWlXKNEmQGHVwMdstpH0tfQcWAeNiAfa3BRAiS
	40vfS71Ro1/YUEBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p9TMHMRczeVMvmwrlaRP+BMU87GRBSum2ylV5qGOS24=;
	b=cRnQ54ZpaFe6nom5Tp1Lv2A9NqNU7XxU7Tl1vfVu9ZBmzn4GCmqa4IThdmqXi6E5DukUTt
	iGtm9mZMxiFS5j/UJLEBkLoh3fwxWOccpAeoSihEW8q3pEMFoZIbW81uMrQA0R9l4Ur1G4
	vZH50c/x+5cs9Wnxmn6x8lo/meEfO6A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p9TMHMRczeVMvmwrlaRP+BMU87GRBSum2ylV5qGOS24=;
	b=AT79++vf820g1JsAi39uhlhUphwLWwg+BE/WkHpVHsaRfRijMVxKNsqDq/sKebSeGZD5PR
	EpuCWYMOADEL11Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E828A134C6;
	Tue,  8 Dec 2026 14:12:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZLN1LE0QGGtiEgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:12:29 +0000
Date: Tue, 08 Dec 2026 15:12:29 +0100
Message-ID: <87jyljoo8i.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: bentiss@kernel.org, jikos@kernel.org
Cc: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
	tiwai@suse.com,
	perex@perex.cz,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/8] the Topping M62's and E2x2 OTG's vendor controls, on the component framework
In-Reply-To: <87tskwxemd.wl-tiwai@suse.de>
References: <20261018205711.168291-1-mikhail.v.gavrilov@gmail.com>
	<877bjdai6n.wl-tiwai@suse.de>
	<CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
	<87tskwxemd.wl-tiwai@suse.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,suse.com,perex.cz,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 02 Dec 2026 09:37:14 +0100,
Takashi Iwai wrote:
> 
> On Tue, 01 Dec 2026 23:28:44 +0100,
> Mikhail Gavrilov wrote:
> > 
> > On Mon, Oct 19, 2026 at 7:17 PM Takashi Iwai <tiwai@suse.de> wrote:
> > >
> > > Mikhail, this can't work for upstreaming.  You expanded your series in
> > > the very last day of the 7.3 quite significantly.  That makes all
> > > patches mandatory to be reviewed again, and it means that it's not for
> > > 7.4 but for 7.5 in the next year.
> > >
> > > And for 7.5 stuff, now is the worst time for review, as the merge
> > > window for 7.4 was opened today.  So either have patience for the
> > > future, or try to fit with the kernel development cycle.
> > >
> > 
> > Hi Takashi,
> > 
> > A gentle ping on this series for 7.5. v10 still applies to your
> > for-next without changes.
> 
> See why it's not good to post a large series at a wrong timing? ;)
> 
> About the patches: I haven't heard from HID maintainers about the two
> HID patches yet.
> 
> Jiri, Benjamin, is it OK to take this series for 7.5 via sound tree?
>   https://lore.kernel.org/all/20261018205711.168291-1-mikhail.v.gavrilov@gmail.com

Another ping to HID people.

If no objection comes up, I'm going to merge the series in this week.


thanks,

Takashi
