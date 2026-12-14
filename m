Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284998;
	b=jy7X2P0Qmd3aneutJmFyvKSS7g/TvAJOQbtRyZrgrjoLQIin7xa/5oSQS4IAYLg/CGq5
	 7MDK7709jMlohsSDVvQQYzlxa80Y5eW5WWjLXbkaiw+yqrvO6MFCwl0eqrc/5W9GwHlSK
	 AMq3+nQV6AmomnB1kuu/B52EGgHeky5pG6qi4yDnsiV/kwCAQoZda7ij0YcZ/fLqSeY8S
	 U5utVGHmdiNkpgrwtC5pmlvC2R0jzUdCypku2i3unWP/tUK98/xzMp0QPKj0Vxfjh++i2
	 TOfr8FmB78MiWBMUVJqhNLDEw+JdWjKLZlDTDymU5KaobsPp1TgUlRv4hbtMLg5J1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284998;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Z/cCDYWBCv6g9tzsaajFEj+NOKFmwq7cSNkcqo+M+5E=;
	b=s9TbToOZAcYXcdP6LPfLNnfEmYTua37y+RbYUZTvA31Aq5HhKDHnqYFmphACyypOozV2
	 gjqfc/7ojFDThfthLF4bDW4O+26ZbderMhFeCSKaWw9BJ4ZamBbEY6SuVadf1IrfkmZ3+
	 zvKKjXlBMwB0gE58Lx9I1yziKkr5G/NcBUM5W6rHAha5dU5LWC0pL8DNilHNCmQC3AeP4
	 xrCit+xpAaZqJFlN2bwOk+5xdQq164Vc0vK8OfOlmPN/lHaDcjIiiJj/UAB7yMiTR48dV
	 hnoEuBD5eTmkKwyQ4wpadvdSf3v0aUphxXNAbdDt5oz2vW/tCmx+yUutGyuheWKvsZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjvJv7r5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56985606A31D;
	Mon, 14 Dec 2026 21:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjvJv7r5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979E11F00936;
	Mon, 14 Dec 2026 21:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284998;
	bh=Z/cCDYWBCv6g9tzsaajFEj+NOKFmwq7cSNkcqo+M+5E=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZjvJv7r5Z828AuOBC12o3MroBEqrl+IlZwiH8K4o+dBsi6CS2u4vZXzJIXzOdtLzH
	 HP5wvoHwiuS2TsGYEEIvVouA80+doQe6cBplBejNcamkt4fNdqz0oBt40FdO9iPHhs
	 LEcLLXx2+0tvCtAbIsOYWNTDAh7jZPmPtXkWB2h6uicAcpnTAQPX/mW7nWkYkhJyTZ
	 GvPL9LeeXkYuJGQIzt5k+Urepyg5rk9jBTEJTl7/DAtexddQttIdVHTJPH1Xws8ApV
	 LaxLz7S6OV1/IMCKhPkJYpW95o4l3ZBcqufzNLOZwTHN0oIlVqmRj06/rowvy2Bfgn
	 sx8T8o5+pxPCw==
Date: Mon, 14 Dec 2026 22:49:55 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Andrea Spitaleri <spita90@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    =?ISO-8859-15?Q?Filipe_La=EDns?= <lains@riseup.net>, 
    linux-input@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-hidpp: fix G920 force feedback init timing
 out
In-Reply-To: <20261130141337.14283-1-spita90@gmail.com>
Message-ID: <266614r7-ops1-507s-p04q-rr0sp1450q1p@xreary.bet>
References: <20261130141337.14283-1-spita90@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 30 Nov 2026, Andrea Spitaleri wrote:

> Since commit 544315e40172 ("HID: logitech-hidpp: move FF initialization
> to .input_configured()"), the force feedback of the G920 (and of the
> G923 for Xbox, which shares its class) no longer initializes:
> 
>   logitech-hidpp-device 0003:046D:C262.000A: Unable to initialize force feedback support, errno -110
> 
> hidpp_input_configured() runs from hid_connect(), which hidpp_probe()
> calls right after hid_device_io_stop(). While IO is stopped,
> __hid_input_report() cannot take driver_input_lock and drops every
> incoming report, so the answer to the first HID++ request of
> g920_get_config() never reaches hidpp_raw_event().
> hidpp_send_message_sync() waits 5 seconds for it, gets an empty response,
> tries twice more and returns -ETIMEDOUT: the probe takes 15 seconds
> longer and the wheel is left without force feedback.
> 
> Start IO for the duration of the force feedback initialization.
> hdev->claimed is still empty at that point, so the incoming reports only
> reach the driver's raw_event, not hid-input, hiddev or hidraw, which are
> not connected yet.
> 
> Tested on a G920 (046d:c262) with 7.3.4: the wheel probes at once and
> has its force feedback again, as on 7.2.
> 
> Fixes: 544315e40172 ("HID: logitech-hidpp: move FF initialization to .input_configured()")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Andrea Spitaleri <spita90@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

