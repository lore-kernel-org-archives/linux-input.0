Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127890;
	b=wri40fFq6YlD9mXk4bPM6wEqK0wKlVTbndWsIUkD5bigefJyHhiU3163N3tfkANfxiCN
	 XhUbQHi1E39oKvAVi3mPAUTvm+cJXwB5CLSD/bYaTvixPaxrh1jk3GaNAw1Z2EXY6Lh9T
	 OKoeEWkUJia/fqK8xpA8zUHhZaBIVhEhSNGZn6woYoEvjzcP1ZFwtMLypoVyg65r+Y6eH
	 SGXN+8GojymMZNfuhQiXktjvTY576GW15yGBDrrBZpDurKhXuxQ5FZtj/r6VHUKT8zvxc
	 VyB1P7cYO+8Z2/WVPNi+LlIZHhb9ZELZmuy6ibxnWPdN2uOIDpzvmUQvCVQmCn2kGew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127890;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=t059Qldw5Z25wZ43wYup4DaVYyXHqZ6jxA9ofmi0ly4=;
	b=qaFAkCOf7HinpkNyzFmbKOHYo/+n54OzoS0XGSjKK8JheW0wAOivYRc+CYpUmWHFC03a
	 Il4ql15VOcgPHJH7s07dys7/X6JLLoJDLBMEqS3tCZi98ET7OhB40X2Rlqi3rnBGAHUOn
	 EfB13e85wnxkIR5/qaunQDABgQiDTziTRRxwX+lWZUF3k95H3Y0IMxGxinvj+4hwmtNvP
	 meIvqXLvGC/YiRV+WpfsrOpKZgUylEhG/ga44/6ffPOSlIxroouXTsyQc8ic9F4xTNZH2
	 wnQfdo/v1IoEvScP9zf96oCS6BP5vl2dZFJru/ox4+zaJSAa5IwdrL7dMBl0Kv7mNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D05aD4fv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F71B606A335
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 12:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D05aD4fv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D79A71F00934;
	Tue,  1 Dec 2026 12:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127889;
	bh=t059Qldw5Z25wZ43wYup4DaVYyXHqZ6jxA9ofmi0ly4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=D05aD4fvBmL9dowctZb+4v9pZUHJ4QBjq6ZjZ24S0bxmD90jH3NJLj3orHaXfYEPy
	 lk0VUMaLkgBLIrL06I/NKAvSCAHkVgASHheCu3HFTNRRliZaN2PNwmQB84oi04DA+I
	 NazGJ8MiTefo85yOtw3HNM8cGyuE6zEhS6TRulj2ZMeV1ltyd/A8CDC9+e+KnyiR92
	 cC0Ut0tY5nFwqnlXkXLhPsoZUAPSBmAwpmqccxuBCGxbwgMeKLFXRE72l71pwonEhH
	 tfl1BjM8IG+hnOJmDcGRgjB80bLCoyyEXuKyZAlTGHhgeI+ScNGdWsM5Q7yJLjB17s
	 ir0qOba16Giwg==
Date: Tue, 1 Dec 2026 13:24:46 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Sean Seymour <sean@seanjseymour.com>
cc: Roderick Colenbrander <roderick.colenbrander@sony.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: playstation: notify power supply core of battery
 changes
In-Reply-To: <20261130-playstation-battery-uevent-v1-1-717657f5ea2b@seanjseymour.com>
Message-ID: <0no2oo98-3nnn-1po5-ps14-o8n6q16nnnq8@xreary.bet>
References: <20261130-playstation-battery-uevent-v1-1-717657f5ea2b@seanjseymour.com>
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

On Mon, 30 Nov 2026, Sean Seymour via B4 Relay wrote:

> From: Sean Seymour <sean@seanjseymour.com>
> 
> The driver updates battery_status and battery_capacity from the input
> report handler but never calls power_supply_changed(), so no uevent is
> emitted when they change. Userspace such as UPower only notices on its
> next poll, so plugging in or unplugging the charging cable of a
> DualSense or DualShock 4 shows up in desktop environments late; up to
> 30 seconds in my testing with UPower's defaults.
> 
> Compare the new values with the cached ones under the lock and call
> power_supply_changed() after dropping it when they differ.
> power_supply_changed() does not sleep, so it can be called from the
> raw_event path, as hid-logitech-hidpp already does. The capacity is
> reported in 10% steps, so this does not generate frequent events.
> 
> The battery is always registered by the time reports are parsed: the
> HID core does not deliver input reports to the driver until probe has
> returned, and probe fails if the battery cannot be registered.
> 
> Tested with two DualSense controllers over Bluetooth, swapping a USB
> charging cable between them: the uevent now arrives within a few
> milliseconds of the status change. The DualShock 4 path is
> compile-tested only.
> 
> The patch and this message were drafted with an AI coding assistant
> (Claude) and reviewed, built and tested by me.
> 
> Signed-off-by: Sean Seymour <sean@seanjseymour.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

