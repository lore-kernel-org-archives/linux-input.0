Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188407;
	b=5U5SpVoW1Fm/BtCt4giDUxa7Z9pwhu+KLkJTZR+pl4tfXlMJeXM2qyQUiogMfJwkZnef
	 XeBQtVZyN1ExmmwfSVx/4VwS75XkF3QJl2MEZMeeedYMlOuxqMnh/6yKWShVIqibjRZQ8
	 jZskePD10Vpdzr6OYOAbNxjhg2xC3g1erWTIWT3KMKXo6nWehXma3ICsR44Zf4vYRidSg
	 v4UlVmBUXvFUz7Wz0PdFBAkOczl0ZK68fjFUsCNrr7rfD4ggIIETDdXlzSuoUlr0g82i6
	 p1nKG2yV3YfGqQ7JHhGQmn5owLgh9G9uZjYDzvmxgXT08cORKFhS2uae92c8iyUa1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fd17SGU4jCMpnslgu4aepbsiI1PpKEyTPUAqz0j7wMk=;
	b=YTh1MP7Tr4ijb/36VbFw86FZoibzilfsMfKpsl/H6iV1f/J56Qj70zfS/N3wKJTO4V2a
	 tJ+DUdkM49U2AaxP2JZ1yTYeE5wkue9zr3S5Kyby+6Q8c0mde0/Tg2YmemTiHHf1PgZc/
	 COf35aOaHcs953lSET2LXjsDEIaqNykaw9aPmk5LxnfJ6H/kNw5EHbSlzMS9cd4aTLhgQ
	 Xb/Krdv4pVUfhL+yWGwIRm0rnZoKDSFHDFO9qOZuvOASxa1LUTzTb23H1AYjR6AhCIfDH
	 QVQkJulTxvPub30dA4uguDMWpvhyEV40pQFlTg+3GraOOoGLKNnLw9Z6Ocirz0OWUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX4HNRMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77FC606A331;
	Sun, 13 Dec 2026 19:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX4HNRMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5C71F00936;
	Sun, 13 Dec 2026 19:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188406;
	bh=fd17SGU4jCMpnslgu4aepbsiI1PpKEyTPUAqz0j7wMk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UX4HNRMV/k4SbuPMMlM2N4XJgGyyo3QYAFhhHim+22TpuMvkRZnQ2vtj2arWSnzNT
	 UMqx9CVK7nnIVVbPsLhGabL0uvPDUbkrj5H65z2dL0Tp6v57NF6dRA2jsMPvX8OXXA
	 WR8m8b0xnUQjkAEjJTgdCPo+rDSZgSdbNsEND0qTjT12VvPmU/ujytmxBwlz9l8mFM
	 HevngoaaAKcA1776FMGBD+NzV0Jl0Xp/kiu+Lxc+wOCLrdPGq9U3W20SCHrnyLyb48
	 SgnkfTD22U6lMDoBXDgoO0q1UqNImjZFwYqoZ8xo83yV6yspYE43QVFmrn8VxR6D9C
	 NEWfBsh0PSe6w==
Date: Sun, 13 Dec 2026 19:00:01 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default
 low presence threshold
Message-ID: <20261213190001.19e397b4@jic23-hlaptop>
In-Reply-To: <20261210184910.14167-5-ardox@axos-project.com>
References: <20261210184910.14167-1-ardox@axos-project.com>
	<20261210184910.14167-5-ardox@axos-project.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 19:49:10 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> On some HID Human Presence Detection (HPD) sensors (such as the
> Shinetech ASUS HPD sensor), the low presence distance threshold
> feature defaults to 0 on cold boot and after system resume, preventing
> presence state transitions from firing.
> 
> Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
> resume; if unset or out of range, initialize it to a sensible default
> (1200 mm, clamped to the device's reported min/max feature bounds and
> converted to the attribute's HID linear unit exponent).
> 

What is the impact of it not being set?  Can userspace turn it on later
for example?  I'm not entirely clear why a kernel fix is the right choice.

> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>

Just a few questions around runtime PM from me.

This will need review from those more familiar with the HID
sensors stuff than I am.

Jonathan

> ---
>  drivers/iio/light/hid-sensor-prox.c | 224 +++++++++++++++++++++++++++-
>  1 file changed, 222 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
> index 5b7af46f5..6f237784b 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c


>  
> +static int __maybe_unused hid_prox_suspend(struct device *dev)
> +{
> +	if (!hid_sensor_pm_ops.suspend)
> +		return 0;
> +
> +	return hid_sensor_pm_ops.suspend(dev);
> +}
> +
> +static int __maybe_unused hid_prox_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct prox_state *prox_state = iio_priv(indio_dev);
> +	int ret;
> +
> +	scoped_guard(mutex, &prox_state->threshold_lock)
> +		prox_state->threshold_configured = false;
> +
> +	if (!hid_sensor_pm_ops.resume) {
> +		prox_ensure_presence_threshold(prox_state, false);
> +		return 0;
> +	}
> +
> +	ret = hid_sensor_pm_ops.resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	prox_ensure_presence_threshold(prox_state, false);
> +
> +	return 0;
> +}
> +
> +static int __maybe_unused hid_prox_runtime_suspend(struct device *dev)
> +{
> +	if (!hid_sensor_pm_ops.runtime_suspend)
> +		return 0;
> +
> +	return hid_sensor_pm_ops.runtime_suspend(dev);

Should this be using the pm_runtime_force_suspend() helper to avoid bothering
to suspend the already suspended?

> +}
> +
> +static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct prox_state *prox_state = iio_priv(indio_dev);
> +	int ret;
> +
> +	if (!hid_sensor_pm_ops.runtime_resume)
> +		return 0;
> +
> +	ret = hid_sensor_pm_ops.runtime_resume(dev);

Similar to above. There are helpers for this corner.

> +	if (ret)
> +		return ret;
> +
> +	prox_ensure_presence_threshold(prox_state, true);
> +
> +	return 0;
> +}

