Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922288;
	b=ofrWbWp7O6koOoqe3ZM/BF9PgHfrmX/eGIzxOWbbyIP5mTUV0lWFvdqrSF/ke26XYQFn
	 2FGKEQypFsAzZVKdzTmqmghe1muwYY+yAtvxdNXqzgM63wqgbLAJqkJIuO5OXKww2W7Cs
	 5lh4mGRP4jOn+PH/9sLcl4kZUGFAmnLspj7VcfsaMht9Vc2uD6ZOVkcVxNwcXkvawlezt
	 L+SPPN3ykMPlfJ+XHuqLugWVT18VdcHZWX67UjCwidlmL2nS7LI+c0ey+2iVv9gEVEXBg
	 3gmgKeSK5G0OpyBvuNQ7d2qo8m0mNzzs2/vZFHqPWpllrAOsnDyx+/wGaNlbuRo3sWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922288;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=MeW5c0h4svS9rT9awyHUY13o7atlJ1PtVx8Z7S4fqxc=;
	b=ofHaGEzNcS1P6I4KCcLCoOZI95WFd9evuMuD/JQd/TVROJgebXN5RwjLlQp7LXgHEjx0
	 2+at7IA08QHBRwaTuIRytKH2BDxKJQhgCmFcFiK1PLp+NhhJUOTCGq3SIJKlhEyDunle3
	 cFQaJ4Sna//TOFvTAD1qZpcFf7jPf9iy9swYafwBYp2WgX0Av0nrqT/a4ykeDhmwwusbX
	 UR8sw4bYYuHf/x2b6svfNLX4anPXQWrEWUxclZwE5E5FaZQ8hUClxQHe0G3fcStCsBxT3
	 q5nb5oV58x3SojL1Mj+shQJ4LiuUH3stw4vOl/7ab5OrAJwmMNvwTxcQENgUpHTL9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HReAaB+l;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FQDbB5DQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HReAaB+l;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FQDbB5DQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F74606A31A;
	Thu, 10 Dec 2026 17:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HReAaB+l;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FQDbB5DQ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HReAaB+l;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FQDbB5DQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0E79D337B8;
	Thu, 10 Dec 2026 17:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796922282; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MeW5c0h4svS9rT9awyHUY13o7atlJ1PtVx8Z7S4fqxc=;
	b=HReAaB+lJZi+kPP9k2sqtIUc8J70OhKCz3Se6MV3CrpT51rPe3WOSsOUISVqN5V+/SrnWM
	aEd7wCKY1qZxobsRN0hd5E4ckxoONTo0zJEHCKk1Fg6X6vHK6nCenDcwn+BzOrAAx8/8cc
	fFAj385a60f4S2D7TqLVvql/qY3452Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796922282;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MeW5c0h4svS9rT9awyHUY13o7atlJ1PtVx8Z7S4fqxc=;
	b=FQDbB5DQEhAnvDv3GsJ769q/6TPA9mR8aRnFXm2s7UkwLKacK00oXGwYirUwfJf5UXsU+q
	NTtnfW1NCGYrGQCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=HReAaB+l;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=FQDbB5DQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796922282; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MeW5c0h4svS9rT9awyHUY13o7atlJ1PtVx8Z7S4fqxc=;
	b=HReAaB+lJZi+kPP9k2sqtIUc8J70OhKCz3Se6MV3CrpT51rPe3WOSsOUISVqN5V+/SrnWM
	aEd7wCKY1qZxobsRN0hd5E4ckxoONTo0zJEHCKk1Fg6X6vHK6nCenDcwn+BzOrAAx8/8cc
	fFAj385a60f4S2D7TqLVvql/qY3452Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796922282;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MeW5c0h4svS9rT9awyHUY13o7atlJ1PtVx8Z7S4fqxc=;
	b=FQDbB5DQEhAnvDv3GsJ769q/6TPA9mR8aRnFXm2s7UkwLKacK00oXGwYirUwfJf5UXsU+q
	NTtnfW1NCGYrGQCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 29B621364E;
	Thu, 10 Dec 2026 17:04:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mrqQAajbGmtrDgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 17:04:40 +0000
Date: Thu, 10 Dec 2026 18:04:39 +0100
Message-ID: <87y09x6p94.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: bentiss@kernel.org,
	jikos@kernel.org,
	Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
	tiwai@suse.com,
	perex@perex.cz,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/8] the Topping M62's and E2x2 OTG's vendor controls, on the component framework
In-Reply-To: <87jyljoo8i.wl-tiwai@suse.de>
References: <20261018205711.168291-1-mikhail.v.gavrilov@gmail.com>
	<877bjdai6n.wl-tiwai@suse.de>
	<CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
	<87tskwxemd.wl-tiwai@suse.de>
	<87jyljoo8i.wl-tiwai@suse.de>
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,suse.com,perex.cz,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 0E79D337B8
X-Spam-Flag: NO

On Tue, 08 Dec 2026 15:12:29 +0100,
Takashi Iwai wrote:
> 
> On Wed, 02 Dec 2026 09:37:14 +0100,
> Takashi Iwai wrote:
> > 
> > On Tue, 01 Dec 2026 23:28:44 +0100,
> > Mikhail Gavrilov wrote:
> > > 
> > > On Mon, Oct 19, 2026 at 7:17 PM Takashi Iwai <tiwai@suse.de> wrote:
> > > >
> > > > Mikhail, this can't work for upstreaming.  You expanded your series in
> > > > the very last day of the 7.3 quite significantly.  That makes all
> > > > patches mandatory to be reviewed again, and it means that it's not for
> > > > 7.4 but for 7.5 in the next year.
> > > >
> > > > And for 7.5 stuff, now is the worst time for review, as the merge
> > > > window for 7.4 was opened today.  So either have patience for the
> > > > future, or try to fit with the kernel development cycle.
> > > >
> > > 
> > > Hi Takashi,
> > > 
> > > A gentle ping on this series for 7.5. v10 still applies to your
> > > for-next without changes.
> > 
> > See why it's not good to post a large series at a wrong timing? ;)
> > 
> > About the patches: I haven't heard from HID maintainers about the two
> > HID patches yet.
> > 
> > Jiri, Benjamin, is it OK to take this series for 7.5 via sound tree?
> >   https://lore.kernel.org/all/20261018205711.168291-1-mikhail.v.gavrilov@gmail.com
> 
> Another ping to HID people.
> 
> If no objection comes up, I'm going to merge the series in this week.

Now merged to for-next branch.


Takashi
