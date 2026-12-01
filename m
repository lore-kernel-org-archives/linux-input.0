Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126148;
	b=l6u6TTQQtAqdV03XB6L2lwy6mGErE5F1uUyCOM9EKy3lyRBdjvpAp/mPoV4/HuZq2MDS
	 nMWGv1lfthdvN333bSeyWu34z39GWAa1xlU1vGlVXQkTkHrBO4NrV4Q4w+KefxxckRH2y
	 4JsBqwlkgpMVfUEO6baepASHwiAHyWFpVAZkaX5KQkepCIkhub9lHEW97+tkWwxfpVNQf
	 Z99e9t/oVblfWTOH+IviCiZLTwE31Zja8RMgtEnySPoCiF/99atcIrfUd7w1/yvqVuQ6z
	 CWHFzyGZ/ILuWk7Rcqnn0/YjLB9RmFH7+eAo2GPmmKVHqpYuYDEHt1hBNrcKdbUZItw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126148;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=aMYtjEiGZgfklozbuDPhPYgnthhVFnXbtYxMH13GxnI=;
	b=RVgBP17vg/hO+fCqg7BAf8VZQeSAezmkNzdPUkJQohQYSi9Pw4F46tTFmoY3yLq22y9O
	 i/sbfuhhuobY9i3zANCHAL78DQ+M9bYRx0EzuxdIB9gVHJiaZjCnvh8UitWJu5zjRZtOA
	 VUXOnA89Qaa5I8tYs7kh6Jy1wI3eb9hQr3yXPnBpsX6d9+joBn51SO1uTKqQmdfhT2bf+
	 ZIlCUk3W1fWcLWGVHLZWv5a2whHullFYu7LTKot5DHkdFX1RT+GF+zYAzTfOaYst3TxXu
	 SIV91BvTgprsWGGf+R6YMN5CQZvv+cPVpVVTr3SiGO2hqH0o4kbv7pVmaQVLYYjBXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LisMvljL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89D1606A32A;
	Tue,  1 Dec 2026 11:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LisMvljL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D9C1F00898;
	Tue,  1 Dec 2026 11:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126148;
	bh=aMYtjEiGZgfklozbuDPhPYgnthhVFnXbtYxMH13GxnI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=LisMvljLtg2jCzdz3PV1JUleERr8A7fEkAwlBXR7E2OMqazqOPgPxjnNJqM0CHovb
	 PfQo93Z87xp2ObpsrFkD6VGJndQXPOAoBoMCpROGCmWhdIiwZ//W7ZoIyG6GypZsfV
	 L5oXFD8T31rKh1IQgLiPXHE0DOZMHqVTmlIyAu2y7UZmDdJnlHtIe5FNC+SA8B+AY+
	 bXS3Clf8VhExTfZOqheP6tXehYittSH2XNgAZaFmkxzb+YSEnWM6nBzNMv0lyAHkV5
	 WLXQhAz4LNpvssWRtxrWI/IsLtMwoRUvlPXpZH6YlAyJAPwIoRVTr+0MXFNBUbPRt4
	 /6/+0FZel1RSQ==
Date: Tue, 1 Dec 2026 12:55:45 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Vishnu Sankar <vishnuocv@gmail.com>
cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, bentiss@kernel.org, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
    vsankar@lenovo.com
Subject: Re: [PATCH] HID: lenovo: Add keyboard backlight support for the X13
 detachable folio
In-Reply-To: <20261021200841.75370-1-vishnuocv@gmail.com>
Message-ID: <p550o127-q5os-8rqs-490q-593prs90570q@xreary.bet>
References: <20261021200841.75370-1-vishnuocv@gmail.com>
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

On Thu, 22 Oct 2026, Vishnu Sankar wrote:

> The keyboard backlight of the ThinkPad X13 detachable folio is reached
> over HID rather than through the EC, so thinkpad_acpi exposes nothing
> for it and userspace can neither read the level nor set it.
> 
> The folio takes and reports the level over the same vendor reports this
> driver already uses for the Fn-lock, mute and mic-mute indicators, so
> register a kbd_backlight LED class device on top of them.
> 
> The firmware cycles the level on Fn+Space by itself.  Report the
> resulting state to the LED class device instead of the keypress, which
> userspace would otherwise act on a second time.
> 
> Tested on a ThinkPad X13 Detachable (17ef:62af), BIOS R3IET32WM.
> 
> Suggested-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>

Applied to hid.git#for-7.5/lenovo, thanks.

-- 
Jiri Kosina
SUSE Labs

