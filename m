Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657329;
	b=mWI/m3tSllG0yMNNGolMaE4CfI1PQ8s0iaWY+N3CiCLu88B1l5KLST61u+Gyq7jojPSm
	 ndrk4N0V4tTXAABFzZdqkis11Hqz3sp/Qlee3BRnhKmZ6RinHH33Rg/I7DUL1FTU9I7iB
	 JV2u36/iaDz2ZL9Y0u+v6v+X+EZo5z3pSn14rolIu3fLjKtNP2HMrXuZ9o2Gy4jsc+QOM
	 Xqh6ETkntv5VKiZDoglBBEsEGgQprBgoGVsEzCrvI9vst46VQd1lT+d/nAQt3SsrN9mFi
	 Dz7ckauYEGOkRpZiqqEAOemfcfbkK8S4hdFvbXjqPlka0md3CIIimSAwoWmi3dEwImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657329;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0AGamS/6SKBMnSds0GRjyGdI47YpI0OWQhaQT5h81Zk=;
	b=lOlmKvsnZgYyLxMHRUIFxqoIbcUfHohlvY/ksAjAYgdQhXeok3LLi/S7EtmiMPgDCodO
	 NErJB39kjQOIvetG63NiJjFuXUlwXCBFxMSKJno1kJvHS/Esat/2yB2Gi7tozAYtH1D3z
	 vjgMwZbIS0cZYMnd4CozRXfyZRluA36vU48IaU3M+4NX3rxoV9oXgQZwDzwHjA9sAp4ZK
	 2uCUfgvDqcMWeoCZohQwUAhqW7eFgna7L8bccn+mSkB8sGWhSQ3lvSqA5fUPqM0j/Jyn5
	 /+DMdi0joV9Nd+JXAMbm2cLhpqhGKr8BdYMd1ZJEIWZov8b6NyyvOq6Jqpk6azo8t0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4I3bts3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E93606A31F;
	Wed, 30 Dec 2026 19:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4I3bts3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781851F000DA;
	Wed, 30 Dec 2026 19:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657329;
	bh=0AGamS/6SKBMnSds0GRjyGdI47YpI0OWQhaQT5h81Zk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U4I3bts3AfIGm1UVas6vEw6k3iCcF/n3rouXz58JWVFg+XhumNlvAF4Qg3mD6ofGS
	 S2t3b2+72rFUgnune6Gk6vnVCucGhOTt7rL7OSc9tAuym2/1Z9TvM3rXlPcbmEGjL4
	 uiRRPiMnqgP2hdijc96RQlWKi2xfQPJoFO3ykrqdqF6ESkWWoqu6Tgivd5DjtrnE4/
	 SkWZh2tFo2JBUVcdi59N8e5ODhRYWvh+tTQk2mwaDnle8wMeaIPMigTWD+YCjH7fna
	 plPzKBqC/aAT0t62eaJrJHVtldBcGjfa6jAtCyet8c/UGaCYOCzG8g2ypX08IxEBJ+
	 9eVZUJKWcKOaA==
Date: Wed, 30 Dec 2026 19:02:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Joonhoe Kim <26rote@gmail.com>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Hans de Goede
 <hansg@kernel.org>, linux-iio@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: hid-sensor-trigger: Power active sensors back up
 after resume
Message-ID: <20261230190200.45e708e5@jic23-hlaptop>
In-Reply-To: <20261216162608.38c2ff642ff59cd8@analog.com>
References: <20261216155355.10149-1-26rote@gmail.com>
	<20261216162608.38c2ff642ff59cd8@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 16:26:08 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Thu, 17 Dec 2026 00:53:55 +0900, Joonhoe Kim wrote:
> > When the last user of a sensor goes away, runtime PM keeps the sensor on
> > for the 3 s autosuspend delay. If the system suspends within that time,
> > hid_sensor_suspend() powers the sensor off, but its runtime PM status
> > stays active. On resume hid_sensor_set_power_work() does not power it =
=20
>=20
> I guess there are good reasons for this but still odd to me that we
> can get into a state where the system is suspended but runtime status is
> active. Guess is up to driver to make sure to respect the device runtime
> status when it was interrupted by system suspend.

The hand off of resume to a work item is what makes things more complex
here as otherwise we could just call pm_runtime_force_suspend() / resume()

Though now this has me wondering. Can we just call pm_runtime_force_resume()
in the work item?  I can't immediately spot a reason why not as long as that
is guaranteed to run before we can see userspace interactions (I've no idea
if that is true).

>=20
> > up, because user_requested_state is 0. The next user finds the device
> > already active, so the runtime resume callback is not called and the
> > sensor stays off: raw reads time out and return 0, and an enabled buffer
> > gets no samples. This lasts until the sensor is left alone for long
> > enough to autosuspend.
> >
> > A desktop that releases the accelerometer when it turns the display off
> > for suspend, and claims it again after resume, loses automatic screen
> > rotation this way. A program that polls a raw value every two seconds is
> > affected too: it reads 0 after resume for as long as it keeps polling.
> >
> > Decide by the runtime PM status instead, and hold a reference so that
> > the sensor cannot autosuspend while it is being powered up. If it has no
> > user after resume, autosuspend powers it off again. Sensors that were
> > never used are still not touched, as their status is suspended.
> >
> > user_requested_state has no other use, remove it.
> >
> > Fixes: ad7532cefd11 ("iio: hid-sensor-trigger: Don't touch sensors unle=
ss user space requests")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> > ---
> > Tested on a Surface Pro 9 with next-20261215. Raw reads of the
> > accelerometer work right after resume when its last user left just befo=
re
> > the suspend, when it was polled across the suspend, and when it was in
> > use. Without a user after resume it is powered off again, and sensors
> > that were never used get no power-on request.
> >
> > Commit 6f92253024d9 ("iio: hid-sensor-trigger: Fix sometimes not poweri=
ng
> > up the sensor after resume") fixed the same symptom for a sensor that w=
as
> > in use, but counted as unused. Here the count is right: there is no user
> > at the time of the resume, only an active device.
> >
> > An open report about the accelerometer of the Surface Go and the Surface
> > Pro 6 and 8 looks like this bug [1]: no automatic rotation after resume,
> > but on the Surface Go it keeps working if monitor-sensor is left runnin=
g,
> > that is, if the sensor always has a user. I have not confirmed it on the
> > reporter's machine. =20
>=20
> Makes sense to me
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
>=20
> >
> > [1] https://github.com/linux-surface/linux-surface/issues/1681
> >
> > Claude Code helped find the problem and write the patch
> > and the changelog.
> >
> >  .../iio/common/hid-sensors/hid-sensor-trigger.c    | 14 ++++++++------
> >  include/linux/hid-sensor-hub.h                     |  1 -
> >  2 files changed, 8 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/driv=
ers/iio/common/hid-sensors/hid-sensor-trigger.c
> > index 4709f74381a7..bfd61c8c53b3 100644
> > --- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> > +++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> > @@ -187,18 +187,14 @@ int hid_sensor_power_state(struct hid_sensor_comm=
on *st, bool state)
> >  	if (atomic_add_unless(&st->runtime_pm_enable, 1, 1))
> >  		pm_runtime_enable(&st->pdev->dev);
> > =20
> > -	if (state) {
> > -		atomic_inc(&st->user_requested_state);
> > +	if (state)
> >  		return pm_runtime_resume_and_get(&st->pdev->dev);
> > -	}
> > =20
> > -	atomic_dec(&st->user_requested_state);
> >  	pm_runtime_use_autosuspend(&st->pdev->dev);
> >  	pm_runtime_put_autosuspend(&st->pdev->dev);
> > =20
> >  	return 0;
> >  #else
> > -	atomic_set(&st->user_requested_state, state);
> >  	return _hid_sensor_power_state(st, state);
> >  #endif
> >  }
> > @@ -225,8 +221,14 @@ static void hid_sensor_set_power_work(struct work_=
struct *work)
> >  	if (attrb->latency_ms > 0)
> >  		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
> > =20
> > -	if (atomic_read(&attrb->user_requested_state))
> > +	/*
> > +	 * System suspend powers the sensor off without changing its runtime =
PM
> > +	 * status, so a sensor without users can still be active here.
> > +	 */
> > +	if (pm_runtime_get_if_active(&attrb->pdev->dev) > 0) {
> >  		_hid_sensor_power_state(attrb, true);
> > +		pm_runtime_put_autosuspend(&attrb->pdev->dev);
> > +	}
> >  }
> > =20
> >  static int buffer_postenable(struct iio_dev *indio_dev)
> > diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-=
hub.h
> > index aa4ff9a95d86..0506e20a9e30 100644
> > --- a/include/linux/hid-sensor-hub.h
> > +++ b/include/linux/hid-sensor-hub.h
> > @@ -272,7 +272,6 @@ struct hid_sensor_common {
> >  	struct platform_device *pdev;
> >  	unsigned usage_id;
> >  	atomic_t data_ready;
> > -	atomic_t user_requested_state;
> >  	atomic_t runtime_pm_enable;
> >  	int poll_interval;
> >  	int raw_hystersis;
> > --=20
> > 2.56.1 =20
>=20

