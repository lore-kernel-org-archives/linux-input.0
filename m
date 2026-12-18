Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572629;
	b=RG0E/lsdZfUDJDmIHNrxmtipJZ++elw/3i+9+bTMPA1Hq3pwrBtZmreU6cDgu/4f76ar
	 33ufnExytKGwhft8JYpRRI2iJk4F75ZcXsBXjK78dYBFWU22qaGQsxCEnJw3f+6FMz7lF
	 +XuFb4toxcJXPW3d0Bls7Sg47wwb+fbOm2XmqhRZp1hZ+Kj9g2eIcRgD6kuogAuRMF2rJ
	 pYEhOGve9DDyJyCpKKLLY5lK3xZLddhDWy5dnGH4zoBv5qnfO1EfEs8xkFbhpOTFhVwlq
	 E403RRywZ0h01HHyGuAcTDyvT4JmzW0/dfl7vgcdqtWMfpET/idjljz5v7BWEDCM/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q3rwbAI0QAbSH9IAYcw856K7WKjfKLcTyxyrLcPppn0=;
	b=zn5YmDGafmzePBZMhwh6s5Oz9DLsga3PLg8Fxy7zEaoOF7NGj7w7CmneOxCj38Q8iact
	 X15wIqbZ1voV1xT44DZoPaNu2RNcofRUAV8lM5CPcR+DixwXuUw+o2fD53SjJTFt8mnu6
	 AF8NbpIqnciWqhlkp76PM/ngrS5EOgosXIcDozLvIr/ZqIExoHKim5kqIXmeYtJkgOYi6
	 kvl60XDbzivF++fpkxpoxRMa6CVj4DT7OA0gIKKnHkyW7Sepc6B3hggZ0CtmWNIGGEnmy
	 I0qX179/7eb32R7EYB1sUvyZ5B9moXQV/qvAcyAW/bntqu6reW3b94immT9eB9fedCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3eYDCgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB26C606A32C;
	Fri, 18 Dec 2026 05:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3eYDCgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241301F000DA;
	Fri, 18 Dec 2026 05:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572629;
	bh=q3rwbAI0QAbSH9IAYcw856K7WKjfKLcTyxyrLcPppn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H3eYDCgHYKeyz2xAgQtUkztUNjGOPtfVGUemVqLfDP5l4194EfjnGM0cf3T/+U7E5
	 zzeWF/YTOMyxNCUXjnSQ/m4XLoTgfMnlKTa0v+CdMRq2AGBO2ag3qirNbjnOW/hcx7
	 54HL5HrKcDkZmPeMv0eR3kZfM0nkdYk6/b60Pq80uCN7gOR/YSOOYzojEX8IOGdZjr
	 iz5zflhFuz9akuQROZwJQIGdTBZk9pqnoofwNID/LSpiVzPnsRjRMVvan7yld7kKg9
	 PgnUuJJvIVRKGWhsD1DgBWVE1emxan11ZSZDQmmByAJJjkn+omF8kj+j1gC65uIVxF
	 bvKpDBDSx2bXw==
Message-ID: <sashiko-outbox-276779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/9] HID: hid-msi: Drain in-flight MCU traffic before
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-7-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-7-derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:43:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: hid-msi: spurious dev_err in cfg_setup_fn() when racing
  suspend
- [Low] HID: hid-msi: TOCTOU resync check outside rom_mutex in
  commit_store()
--

commit 436a678d552f70b177f479f7afb9d45b2bdc291e
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Drain in-flight MCU traffic before suspend

This commit gates MCU commands on a suspended flag protected by rom_mutex
and cfg_mutex, drains resume work and pending orphan ACKs before suspend,
and changes command reply timeouts from -EBUSY to -ETIMEDOUT.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 4e28e57858848..248b3a7232947 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -899,6 +903,8 @@ static ssize_t commit_store(struct device *dev, struc=
t device_attribute *attr,
>  	flush_delayed_work(&drvdata->rgb_queue);
> =20
>  	guard(mutex)(&drvdata->rom_mutex);
> +	if (READ_ONCE(drvdata->suspended))
> +		return -EBUSY;
> =20
>  	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
>  	if (smp_load_acquire(&drvdata->rgb_dirty))

[Severity: Low]
Can commit_store() still send CLAW_COMMAND_TYPE_SYNC_TO_ROM while
drvdata->resync is true?

drvdata->resync is only checked before flush_delayed_work() and outside
rom_mutex.  Because cfg_resume_fn() clears drvdata->suspended 500 ms
before cfg_setup_fn() runs and clears drvdata->resync, a stalled
commit_store() can pass the suspended check under rom_mutex and issue a
premature flash write instead of returning -EAGAIN:

CPU0                              CPU1
commit_store()
  resync =3D=3D false
  flush_delayed_work(...)
                                  claw_suspend()
                                    suspended =3D true
                                  claw_resume(hdev, true)
                                    resync =3D true
                                  cfg_resume_fn()
                                    suspended =3D false
  guard(mutex)(&rom_mutex)
  suspended =3D=3D false
  claw_hw_output_report(...)  <-- SYNC_TO_ROM while resync is true

Re-checking smp_load_acquire(&drvdata->resync) under rom_mutex alongside
drvdata->suspended would close this window.

[ ... ]

> @@ -2283,14 +2313,37 @@ static int msi_reset_resume(struct hid_device *hd=
ev)
>  static int claw_suspend(struct hid_device *hdev)
>  {
>  	struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	bool orphaned;
> =20
>  	if (!drvdata)
>  		return -ENODEV;
> =20
>  	cancel_delayed_work_sync(&drvdata->cfg_resume);
> +
> +	{
> +		guard(mutex)(&drvdata->rom_mutex);
> +		guard(mutex)(&drvdata->cfg_mutex);
> +		WRITE_ONCE(drvdata->suspended, true);
> +	}
> +
>  	cancel_delayed_work_sync(&drvdata->cfg_setup);
>  	cancel_delayed_work_sync(&drvdata->rgb_queue);

[Severity: Low]
Will setting drvdata->suspended before cancelling cfg_setup cause
cfg_setup_fn() to log spurious dev_err() messages during a normal
suspend?

If cfg_setup_fn() is already running when claw_suspend() sets
drvdata->suspended, its calls to claw_hw_output_report() and
claw_read_rgb_config() fail with -EBUSY and unconditionally log
"Failed to read gamepad mode: -16" and "Failed to read RGB config: -16".
Skipping dev_err() when ret =3D=3D -EBUSY (or checking drvdata->suspended)
would avoid false error logs on suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D7
