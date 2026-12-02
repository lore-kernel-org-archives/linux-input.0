Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229750;
	b=Jo1NWWpx3+dFgI6wh2ZgUTBMy4dK6QiyfFVVEIgPnSLww9qXBanUIGHRfqRV8QROxb4t
	 f0bHbDmX2XjUh1Q3sPIvxLbRCUVD7pKozV6d9PjvwxzqPpHif4wtHopk0PrIB1EZfMb9f
	 VnXa6s6WHzS4jKdWlGSHYpfHxmm+7ETXyUTvrpVasYVM7YzTHj87CY9xXlbyRl5Nh0hLo
	 +LZ45Wit9q8u3yOwArXdabI6my970VGnDDzfeGy+LhM6jiXlDrLfo5qjW65v+kPrlkks4
	 elPaQ7kGgHaw0Fh3qQNGdfDqfBDVy8F+tYWbc7SOIJ2OlggAoH39661QJ82yzAt8EaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229750;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=p5CnlUsjQccbdPtPFCb6iJyEGniXxUYawBhgUutI01rSPCgCRkK5q91qU93ZQucU5owm
	 RqR9PoO4Cq/iCaoDLi+JPyBIFQI7C9hKt/cjbExImPTzoN+kn8IRQEssvlI79GKXqlh0E
	 OV1EbYmw/O35KCaD0sYKAWvEJtdfcyrzEA7fWO9Ko6fM6ETzjBt/JtXiFbE43oFU06Eso
	 GSp76QAmQJG/3LGGEYagbMg8pgzdb5IEBlm4vBaFO8ZYdzczY9k33IdqpFgNtlK5W6QCM
	 //tbosm6q1ngJsJA0qHN79mwoO0WUs/WzcwAokZIGbCE14WuJPfMLsNB7rEJvsiJsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C626606A322;
	Wed,  2 Dec 2026 16:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C626606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6D6EC2045C;
	Wed,  2 Dec 2026 16:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796229746; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=JRy129g7B5xUbJqAoFRIbMxIJ92NaE1qBqYQDx/9v+l5PrkWIl3mcbUpWW5X6H1Ti2KwcR
	yRooB9bSKM/qOapJauNLeKS+WVfUaQZ3Uv5icRSxUhFwP6GAFBnqW7hmeIr7uOr252tcwp
	dr/D5SlkQrklQJNlB2rXCBtBaOYI6G8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796229746;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=1BnnpanJ4qbxeK/O2HQ5SbzqyRabZKD5YFbXxAC+xnpXlQLJ+OvJBl5U/ss45YVX1WFTmd
	wBJ6v6OeZ+2uuZAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=JRy129g7;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1BnnpanJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796229746; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=JRy129g7B5xUbJqAoFRIbMxIJ92NaE1qBqYQDx/9v+l5PrkWIl3mcbUpWW5X6H1Ti2KwcR
	yRooB9bSKM/qOapJauNLeKS+WVfUaQZ3Uv5icRSxUhFwP6GAFBnqW7hmeIr7uOr252tcwp
	dr/D5SlkQrklQJNlB2rXCBtBaOYI6G8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796229746;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=1BnnpanJ4qbxeK/O2HQ5SbzqyRabZKD5YFbXxAC+xnpXlQLJ+OvJBl5U/ss45YVX1WFTmd
	wBJ6v6OeZ+2uuZAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB76B13505;
	Wed,  2 Dec 2026 16:42:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id teo+KHBKEGuLbAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:42:24 +0000
Date: Wed, 02 Dec 2026 17:42:24 +0100
Message-ID: <8733sfws5r.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Leon Romanovsky <leon@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Mans Rullgard <mans@mansr.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@osdl.org>,
	Jeff Garzik <jeff@garzik.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-input@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-coco@lists.linux.dev,
	Alexey Kardashevskiy <aik@amd.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v4 09/33] ALSA: usb-audio: Release interface claims when probe fails
In-Reply-To: <20261124-device-trust-core-v4-9-037eb0d17b1f@nvidia.com>
References: <20261124-device-trust-core-v4-0-037eb0d17b1f@nvidia.com>
	<20261124-device-trust-core-v4-9-037eb0d17b1f@nvidia.com>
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
	TAGGED_RCPT(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[linuxfoundation.org,kernel.org,gmail.com,lunn.ch,armlinux.org.uk,davemloft.net,redhat.com,sipsolutions.net,lwn.net,infradead.org,google.com,8bytes.org,amd.com,arm.com,linux.intel.com,holtmann.org,mediatek.com,mansr.com,rowland.harvard.edu,perex.cz,suse.com,linux-foundation.org,de.ibm.com,osdl.org,garzik.org,intel.com,acm.org,vger.kernel.org,lists.linux.dev,suse.de,ziepe.ca];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[60];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 6D6EC2045C

On Tue, 24 Nov 2026 10:43:40 +0100,
Leon Romanovsky wrote:
> 
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> If the first control-interface probe fails after claiming streaming or
> MIDI interfaces, freeing the card leaves those claims behind. Module
> unload can then race with registration of the claimed interfaces and
> leave dangling driver pointers.
> 
> Release auxiliary claims when discarding a newly created card. Preserve
> them when a failed secondary probe leaves an existing card in use.
> 
> Fixes: 9ad3d6ccf5ee ("[PATCH] USB: Remove USB private semaphore")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

Reviewed-by: Takashi Iwai <tiwai@suse.de>


thanks,

Takashi


> ---
>  sound/usb/card.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/sound/usb/card.c b/sound/usb/card.c
> index 59979b793fe91..56ebdd61f72e7 100644
> --- a/sound/usb/card.c
> +++ b/sound/usb/card.c
> @@ -1090,6 +1090,13 @@ static int usb_audio_probe(struct usb_interface *intf,
>  		atomic_dec(&chip->active);
>  		if (!chip->num_interfaces) {
>  			usb_audio_disconnect_components(chip);
> +			for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++) {
> +				struct usb_interface *iface = dev->actconfig->interface[i];
> +
> +				if (iface->dev.driver == &usb_audio_driver.driver &&
> +				    usb_get_intfdata(iface) == USB_AUDIO_IFACE_UNUSED)
> +					usb_driver_release_interface(&usb_audio_driver, iface);
> +			}
>  			snd_card_free(chip->card);
>  		}
>  	}
> 
> -- 
> 2.56.1
> 
