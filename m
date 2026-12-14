Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251803;
	b=27khoMtUcnHXg0yRnXVZpmW8CMZnJco9RMl8+PMMTpzoQ8/qTmhaDzztmg25nMsi+JLA
	 qF6J/an9D6F6T6WceOUlz2oacjOJu1vct/+n/TfVV7UTs2CaxCuJs2M2PeX9lws6hT/Q2
	 wBTupgo63Zu9CFE6S6z6T//EgYFkFCa8UNTGjw+dywUPcX/ajUyEuf9hFuIYWncrVoxdB
	 pa9Rk2KHrakYc1jHke670hdAEEYYyJh8dHUJjivKmdySWpizSuHJykVggBwjbEcA5CB3N
	 X/8ChiQ01t37zaF/nDVYEo6YxZ2zP5BGgtvLeZ0FRtt9hDBs1+o5b8L/ny7RQ4cREew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251803;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=SLjbvwZTlqO7r3DQmhTwDNNqtJ4OicmZ1G2QCTFV3kY=;
	b=DQhwOh9FdZbEd2enXxF1MqwAAhHWmebfeIS39Ngw99AF15YMzIYuexliGyAsrqG5xyuD
	 aFJFIgNwlWVbJ/zmQzqLn/y9YjjNKRMJFQQxwS0ALxGQ+cJ11Vor9sygKchEUYoo50JV6
	 wDJay22uYE9JtIM0T5Lh9f6uS9SN1zBCY7rAlDGqKCx5LaCvsVbujudtFQArPEMQDJ30l
	 MqtBBfH4ZLPL3HsAFzln+fHChfiyt2FbOw3G8xHG5RI1nFnrSTRVri8iEkVtIBDAWxPPh
	 y9Nv7i+qZYQ/1PEglqqQeeVuHYJ7HFfvqJ0gx1TAUGxKifGgyr4/80HnRxrSt6GVN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.43.98
Received: from 14.mo561.mail-out.ovh.net (14.mo561.mail-out.ovh.net [188.165.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A35B606A697
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 12:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A35B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.54.231])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jp06V3Gf6z5yQJ
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 12:36:34 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-v6q2x (unknown [10.110.178.32])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D640CC113D;
	Mon, 14 Dec 2026 12:36:33 +0000 (UTC)
Received: from axos-project.com ([37.59.142.107])
	by ghost-submission-7ccd8bbbb6-v6q2x with ESMTPSA
	id 4YnXJtHiH2v7QjUAQcvvKw
	(envelope-from <ardox@axos-project.com>); Mon, 14 Dec 2026 12:36:33 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-107S00176fa34bb-92fd-4c82-8ed6-b571a2063e55,
                    EC41BADA061CB7C1022A73FD914CFC8E104BB868) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:185.13.180.223
From: Adrian Arjoca <ardox@axos-project.com>
To: jic23@kernel.org
Cc: ardox@axos-project.com,
	bentiss@kernel.org,
	jikos@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default low presence threshold
Date: Mon, 14 Dec 2026 13:36:31 +0100
Message-ID: <20261214123631.49292-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213190001.19e397b4@jic23-hlaptop>
References: <20261213190001.19e397b4@jic23-hlaptop>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 16344125999178050133
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFHPTqL8X8nt41ZiuTsI5+QAhSTp/epa44e5h7qm9BYdno3+bdvotM25KiXMA4AYOL5dqDk2RO/bVUUJ8CDslg+iL3AalDmWLF4VAqk0sOGhFXf89Sd408NhJJ8lkADP4PAf95/ydhQJJd0YqEl0yFJ0pamp8ccq7jF6SQIoabguH9tVtgzosC8vOCMOAEM25WrLxy0t+AtSe6qOw/rEu3Qdv4fi+U2CmSwR+XLuzY+lus3tfiJlpNqN0Q8tWh1he0mhN+9Lb/Epi7Vns5UOFnD+JqohNuBpho2Qp9IVH1I3mWqSOOFpCCZJbzKgi4pex6YWzoeMBR9PNrd5MttETbsicHL2/JIm+pbBArO36wQkF9WuGjIDcgaRJAst3nBvx8d5OnFnmFR51wzcmxMgmCss7BQmbYicnBaqqSGsQ0NzDtOowGc7FZ0bysg39LsV6Z6mkvVqfeRmwpetWSx1fd/2K73zgGbQGngUqYLbDMMHxfKfPguyveU/q0Kj/m1YUBxdG7IGPuJRTWfs+tIx/52RGpYXDLU4oP2CeYlifnZEoVzRWZkl3Rhh3tGl/leAhmPx7T4vb4L9mORf9TPcdbba2iD3sY16+BywXKhjg05LpOv5eVUTM/aiz51S/6LDf39aYFYBW+jAAZ2cDpPqcnpadsxbikpNMY0jaPbSrEthQ
DKIM-Signature: a=rsa-sha256; bh=SLjbvwZTlqO7r3DQmhTwDNNqtJ4OicmZ1G2QCTFV3kY=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1797251794; v=1;
 b=k1+CuGsu4zX/EKu4mr4nmENe267k/pA87w6htDs8Py9ou1x0YVvsvPc22+Ak4QVjAIDMfrUs
 xhVpcJ4Hjj2K+a9XZd2MGM8pCjtfQMsy8NUb+CET8hEdGGTrg75XA5CTmGp0nPk3Jef0gm7b7bG
 caiNreTw9dxWWVUAlYPh+kz11HK44XJVDslI5qVG99ASfjHk3LmqNV2wQMxAJYZCPbHiDJ6i7zy
 D6W7JCFnKQ+J3nO8oiYgtuhXZbe71LbaFo/WbmVIa0Z3X7906JC3PcPlWfwGAkAVf6f4iCFJTjH
 6kVLMYxAlGR6mPpA1E4AdgrOSMKEgFr8rBMXXLuB5PquA==

On Sun, 13 Dec 2026 19:00:01 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > On some HID Human Presence Detection (HPD) sensors (such as the
> > Shinetech ASUS HPD sensor), the low presence distance threshold
> > feature defaults to 0 on cold boot and after system resume, preventing
> > presence state transitions from firing.
> >
> > Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
> > resume; if unset or out of range, initialize it to a sensible default
> > (1200 mm, clamped to the device's reported min/max feature bounds and
> > converted to the attribute's HID linear unit exponent).
>
> What is the impact of it not being set?  Can userspace turn it on later
> for example?  I'm not entirely clear why a kernel fix is the right choice.

Without this threshold set, the firmware leaves it at 0 on cold boot and
after s2idle resume, which causes presence detection transitions to never
fire at all (presence stays stuck at 0 regardless of distance).

Currently hid-sensor-prox does not expose
HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW via IIO sysfs/events, so userspace
(such as iio-sensor-proxy) has no way to configure it. Initializing a
sensible non-zero default in the driver makes HPD functional out of the
box, while still preserving any valid non-zero value already configured by
firmware or userspace. If exposing it as a configurable IIO attribute is
also desirable, that could be added on top as a follow-up.

> > +static int __maybe_unused hid_prox_suspend(struct device *dev)
> > +{
> > +	if (!hid_sensor_pm_ops.suspend)
> > +		return 0;
> > +
> > +	return hid_sensor_pm_ops.suspend(dev);
> > +}
>
> Should this be using the pm_runtime_force_suspend() helper to avoid bothering
> to suspend the already suspended?
>
> > +static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
> > +{
> > +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> > +	struct prox_state *prox_state = iio_priv(indio_dev);
> > +	int ret;
> > +
> > +	if (!hid_sensor_pm_ops.runtime_resume)
> > +		return 0;
> > +
> > +	ret = hid_sensor_pm_ops.runtime_resume(dev);
>
> Similar to above. There are helpers for this corner.

Makes sense, I'll check how hid_sensor_pm_ops in hid-sensor-trigger.c
interacts with runtime PM and switch to the standard PM helpers
(pm_runtime_force_suspend()/pm_runtime_force_resume() or equivalent) in v3
once we also have feedback from the HID sensor maintainers.

Thanks,
Adrian
