Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316907;
	b=IRjG+hS+YFSiyI1v09AUlW4IWuzjqyOnJEa/Ti7IpMMQcGXszfejNEomR/jdnKkeHpH/
	 /TU9nGs6SRhtUydU6KtVOqKNeTNKMCJ5DR7ond29yvytXjnancOotBS+96j4T4vp24JYt
	 dvNu5XmLRWt5GpI15yECE69Qeccwr9RdLqUwS4veUATpbuK7Gxov0a2c1hh/53WsriZtN
	 zqPVmWB1RP8VS4FNE/1GGPA/wzfHqHPVNVrc4kdJ2dsHFLrjy3IPg56Ar44X3Ljr3i2tK
	 6YASHYeTnjQZagJU45XIli8RURsqHTnsuxTH37UybdfxU+sGlWLky8TCYBtheLwcE4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+nNSZc2O4hTh+ZYNnGH38QJPvoXx2irVF6dQU4LKbVQ=;
	b=sQR9LGc8KTWJNzUKnLuD+HJOKQZ2i3RQ3q1uzxtLT2U0PcB15/Zj/k1FcBKXU1Mie5FI
	 tBiheErLseo55hqNtIDQnr3GvPXBQY2hKMTMsdMSdoixpS2M3mwGsMlIIdqw0cchDvemJ
	 1UJT8yVxp7GwHg40fniNTcmG+NcoWtSMNqwHOgcZBK49hU1VtkdE2oS3tn0d/2DUmZQAn
	 dS4Y1kE1qi/5PxVfmZwvflr31pR6IUkiPYNEFjXkYUfsstV+D3L+UJRZwTLx1GVoMaChh
	 EXC/rnFepPmejBnkqW0DO4nVCdM87A7XefFWbw133F4bZMICK7DJ1yvqLVY/Zw9Smsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="k/WCD2+I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8B0606A331;
	Tue, 15 Dec 2026 06:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k/WCD2+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5502A1F00936;
	Tue, 15 Dec 2026 06:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797316906;
	bh=+nNSZc2O4hTh+ZYNnGH38QJPvoXx2irVF6dQU4LKbVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k/WCD2+Iov5DzBJsHeeBxhYoqlZrAuiFiv5tkREjcYmz8LZKR6obGLdlDfMvqoKUZ
	 dEOqRJ742sxcnPyRlbT/UD1vps80md9PaUg12YUnEVuNQWWDBuFyvYevTTF8UB9CfR
	 7thzYIFp4t/q/G0QDi0wpIQId7gjuypeS7i8eHRA=
Date: Tue, 15 Dec 2026 07:41:32 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jiri Kosina <jikos@kernel.org>
Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org, kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org, pgriffais@valvesoftware.com
Subject: Re: [PATCH v3 8/9] USB: core: quirks: Add RESET_RESUME quirk for MSI
 Claw
Message-ID: <2026121517-flatbed-squash-22c1@gregkh>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-9-derekjohn.clark@gmail.com>
 <r51s51q6-7691-sr98-4173-84n4p40o14q5@xreary.bet>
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
In-Reply-To: <r51s51q6-7691-sr98-4173-84n4p40o14q5@xreary.bet>

On Mon, Dec 14, 2026 at 09:36:41PM +0100, Jiri Kosina wrote:
> On Thu, 10 Dec 2026, Derek J. Clark wrote:
> 
> > The Claw does not come back after a system resume and rebinding the HID
> > driver does not recover it. Resetting the usb_device does, so add
> > USB_QUIRK_RESET_RESUME for the four product IDs.
> > 
> > The quirk is device-wide. In xinput mode xpad holds a vendor-specific
> > interface with no reset_resume, so the core unbinds and rebinds it on
> > each resume and runtime suspend is refused.
> > 
> > Tested on a Claw A8 with usbcore.quirks=0db0:1902:b before the entry
> > went into the table.
> > 
> > Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
> 
> Greg,
> 
> can you please Ack this one so that I can take it with the rest of the 
> series via HID tree?

It's already in the USB tree, so sure, take it again :)

Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
