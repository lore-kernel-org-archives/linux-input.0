Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162345;
	b=Dk7mDOwdG659TF8+ag1B8FORDVisICaHfd0zW8Ds4m1YLCCbskQsHPXzuAnta6c94H3Q
	 lanc7rUSJfZHxdxBHfavxvjpq7zCpBEALT5JBRpkBvdaFlFE9x6GLvH5JFniFWNl/8Rmn
	 sG6A6sEKO2XkuHDqrTusNhvWMYzTtRFEfxiM9tUat7G03yyRKQF+Fe/f3yWCTNYZVjLKC
	 fJzle5bufOalbFYyyF4WetVWQ0/BW0nFlbgnFgJPHQ5abN03rIuB1+ZsJ/9IZ4Tf7g678
	 F1FeMdkyL7Q3Pm93eNGzmH6GvG5LlQ27KSiclRjghMZgxwSyjfPOgpypARO7U+FI2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h6D6tbjByj57T7iEByPp4KEsEpVmdzyt9KEqOCItOSk=;
	b=ZA9KW/0FGuAt7Pn0FJhar0j+10DIkwSUCKtg0OeNrendY7Fk5mSv1UsUNrlllmu1TYwy
	 NlL8Gt+tJekQs401iBhKt5x57ZieHAKiZ5wItta27JWzlSaFcqKScnPCcMVxvsqQhdLwq
	 ic8glN6tqLQEwu+R0o+oDXual7g+5KShTq1b1CGtsaqSTtAfdjI5rhdxFOnjsEEfqXAe7
	 UHmQb2bKpEhE+2rggkR8lX+qCNsEquLUJalVtbV/ot0C8Us58qyienJKOIGAnTXB90y48
	 NEVXDOhAdB3KoArumx/WT/jl95yEPwkdqbbcxkdN+hAblAZ2f0m+rHH2i0ALOxl25Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMEIHv5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BA9606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 01:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMEIHv5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A35D1F000D9;
	Fri, 25 Dec 2026 01:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162345;
	bh=h6D6tbjByj57T7iEByPp4KEsEpVmdzyt9KEqOCItOSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMEIHv5ta/VoddEj42qKrJha28TW7VPeAggftKdyITRurtHI021baneqeBKhrKocm
	 3/A+/Xm+O3P0x71QJq1lA4tBCPGq6NHIuFrXin2GU4AqfdLERxwYqNYF0NGKahbeJX
	 5QzRPy8FtWM0ApQRea8ex4BUgIs7W5DQGmMLoXqS9mP2ebFqyusgLs3g/nY5xzfNz9
	 wWVmHKssLdxcJ9fgV/DUMFBVZ+HiWIpYl/NmyMW5/U7btYJkvy6r07U+G2ov1XFSJt
	 u3aLOWo3amkEXmGjPo/XetVce59mntOOi2+6XeQJ9jLnewZZP70f5ySMhPrLCDbkBq
	 bx23MT3R21+0Q==
Message-ID: <sashiko-outbox-287811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: hid-oxp: fix use-after-free of hdev after
 remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haitham H Titi" <ihaith4m@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <7bd5e944157ea0558a1d195b5d27803bfc66f358.1798161695.git.ihaith4m@gmail.com>
References: <cover.1798161695.git.ihaith4m@gmail.com>
 <7bd5e944157ea0558a1d195b5d27803bfc66f358.1798161695.git.ihaith4m@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 01:32:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] hid: hid-oxp: UAF of led_cdev->dev in oxp_rgb_queue_fn() during
  remove
--

commit 893b3924484ec6043f8240a02fc086f2903fbf0a
Author: Haitham H Titi <ihaith4m@gmail.com>

HID: hid-oxp: fix use-after-free of hdev after remove

This commit unregisters the multicolor RGB LED in oxp_cfg_remove() before
calling cancel_delayed_work_sync() on drvdata.oxp_rgb_queue.

> diff --git a/drivers/hid/hid-oxp.c b/drivers/hid/hid-oxp.c
> index 79dc5f61e5d50..3f482937c5e58 100644
> --- a/drivers/hid/hid-oxp.c
> +++ b/drivers/hid/hid-oxp.c
> @@ -1553,8 +1553,14 @@ static int oxp_hid_probe(struct hid_device *hdev,
>  static void oxp_cfg_remove(struct hid_device *hdev, u16 up)
>  {
>  	/* Gen 2 devices with a hybrid MCU do not set up RGB */
> -	if (up !=3D GEN2_USAGE_PAGE || !oxp_hybrid_mcu_device())
> +	if (up !=3D GEN2_USAGE_PAGE || !oxp_hybrid_mcu_device()) {
> +		/*
> +		 * Unregistering the LED turns it off, which queues oxp_rgb_queue.
> +		 * Do it before cancelling so the work cannot outlive hdev.
> +		 */
> +		devm_led_classdev_multicolor_unregister(&hdev->dev, &oxp_cdev_rgb);
>  		cancel_delayed_work_sync(&drvdata.oxp_rgb_queue);
> +	}

[Severity: High]
Can oxp_rgb_queue_fn() dereference a freed led_cdev->dev here?
devm_led_classdev_multicolor_unregister() calls
device_unregister(led_cdev->dev), freeing oxp_cdev_rgb.led_cdev.dev before
cancel_delayed_work_sync() waits for the work item to finish.

Because mcu_property_out() sleeps 200 ms per command, an in-flight
oxp_rgb_queue_fn() can overlap device_unregister(). When a write then fails
on the disconnecting device, dev_err() dereferences the freed
drvdata.led_mc->led_cdev.dev:

CPU0                                CPU1 (kworker)
oxp_cfg_remove()                    oxp_rgb_queue_fn()
  ...                                 oxp_rgb_status_store()
    led_classdev_unregister()           mcu_property_out()
      device_unregister(dev)              msleep(200)
      /* frees led_cdev->dev */       oxp_rgb_effect_set() -> error
                                      dev_err(led_mc->led_cdev.dev, ...)
                                        <-- use-after-free
  cancel_delayed_work_sync(...)

Calling disable_delayed_work_sync(&drvdata.oxp_rgb_queue) before
devm_led_classdev_multicolor_unregister() would wait for any running work
while still preventing LED_OFF from re-queueing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798161695.gi=
t.ihaith4m@gmail.com?part=3D2
