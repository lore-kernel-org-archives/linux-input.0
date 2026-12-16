Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441056;
	b=O62DG7LrNnZ9Odziv2zk9joVTH1tGp3K9or2tmH26xE6lfJYi18lWqJjFYqLF0xg4ior
	 xz22W1uw1o0wTcfpb6or3wUCTYIMIWu2ljCKhO5FLuv95xax3W0sJDlDhqqSrOKIjW04i
	 Lp7itOwv2toVJnBlJnJBLb1D/yflGVAAswYSla9wy6NLa/fgk8bqMZfrHnw5X3wu/KAd7
	 PSFcffMUKU92XlVk/Vlt7gHcMCgcmKQyDfwmD6pnIbRMbLhg3a1aMsInXT3qNMJPt5b8t
	 kffQsqfmRS+D6edhvSeLjj+iPTdknjKubbL97gzcIFDxfoUJa/20j7bCqWUfMji3thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441056;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y/XoegQUF5zQxWnuPCvUIgMyZjLULRdNwjAP1hHk3R4=;
	b=Z7tSAc3tTj0iPogK5Lp4S0FvIbZCQfT7YRuorAeX1ig1u++JyrZdeusViMz5q+S3oyUO
	 rhJ1PEgBkPJwCHQXsTt5354RgeU1zJTDpMEF/IojXE7VdNwpMgjhzNNoqBXs3qex989Pw
	 uyl0k5y64dLYdph9ncUAubYltgVUebD7FjBDdrkHlVhPYF1ncwN6x4xmNLkJb9ezkShyy
	 9YY2NGTF3yt6jLCID1phE16ccwv5qGPBnphP8kb8enLWKdoVG36QrDepa8hZjKCMdBp6I
	 hdjmNYHkNNHjqhdut1lyHpPzuZ1sfPD3MF5slyQM08Pqz4HESmzwJTniN3zeqjAgYpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJArGp3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BBB606A685;
	Wed, 16 Dec 2026 17:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJArGp3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6923A1F01566;
	Wed, 16 Dec 2026 17:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441056;
	bh=y/XoegQUF5zQxWnuPCvUIgMyZjLULRdNwjAP1hHk3R4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TJArGp3+aEImvbSEVifhP0/9DEUwfiM60DEuMstbQC2B/JXFwdyRf9rkfVBVoF1YN
	 5zEJo3YvEN2xIL8A5AM7QeM3oFc022cSpw2ytxQhWZpey/LgCKt0/ho8qm7fa0JqXQ
	 jat52YX2Gl4JhymC1lIhnl4Jd/V0xbTGPGdX6nhbqajaSXLS20+EQlxlmL4ZVk2n+5
	 xDe7NsQOfTZrscPLbAf7Y/EG2WmuBveMFqgPcY1Mb98/LXVqHPQJymXyKdYzpEe0gT
	 AFFBgRS+chRboRgfiCe4NbFDyXzWtP8qHS4ZozF4t4lKv/WFeYxmBualhHQjveKawn
	 MFHAFvV5lZnsw==
Date: Wed, 16 Dec 2026 19:10:52 +0200
From: Leon Romanovsky <leon@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org,
	linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH v2 01/19] wifi: mac80211_hwsim: lock device for manual
 driver binding
Message-ID: <20261216171052.GM32164@unreal>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-1-a9e33604eecc@nvidia.com>
 <sashiko-outbox-273561@kernel.org>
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
In-Reply-To: <sashiko-outbox-273561@kernel.org>

On Wed, Dec 16, 2026 at 05:05:51PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] wifi: mac80211_hwsim: assign data->dev->driver under
>   device_lock()
> --
> 
> commit 7882af740b30bfe97386006a3ded3d9f8fda5544
> Author: Leon Romanovsky <leon@kernel.org>
> 
> wifi: mac80211_hwsim: lock device for manual driver binding
> 
> This commit wraps the device_bind_driver() call in
> mac80211_hwsim_new_radio() with device_lock() and device_unlock().
> 
> > diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
> > index 49ec2948c68ab..0ff5e97fcb916 100644
> > --- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
> > +++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
> > @@ -5769,7 +5769,9 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
> >  		goto failed_drvdata;
> >  	}
> >  	data->dev->driver = &mac80211_hwsim_driver.driver;
> > +	device_lock(data->dev);
> >  	err = device_bind_driver(data->dev);
> > +	device_unlock(data->dev);
> >  	if (err != 0) {
> >  		pr_debug("mac80211_hwsim: device_bind_driver failed (%d)\n",
> >  		       err);
> 
> [Severity: Low]
> Should device_lock(data->dev) be acquired before assigning
> data->dev->driver?

It can, but that changes nothing. The lock is required around
device_bind_driver(), both according to the documentation and for
future patches that add trust_level. The Wi-Fi driver is expected to
handle concurrent initialization and shutdown safely.

Thanks
