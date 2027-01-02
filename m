Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.59.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922136;
	b=k8JafxIrbSNjsVzgjla+ISt3mrUht8ncxukPC4UOXTDR3LXzWw+//A4MJ5FeH2n2zYZt
	 QLaiYYO3/bht2PeCNtw/5t7vUn3v2k9/V6CMIRE9M8W94cBnAlO6BL+GHmbpylFa/M+fq
	 Zzqq3YLtkGIMxOF2dEuAi3xQBgRmvxOE3NJPTYR8B84CDCqSTKfma7/A32aruoTfqsUah
	 fdFVYfHuP8dwbLOvGPBUqwmChQIE1gtXd/6+IdPxCxAzSKO95XfQbRS2Pbk3b7UwV8f4o
	 cDNo1apYq5KSSs7DaQMFscPORYQ+edmNLCfyospLY9Z90xdi8sTnQ93rBBiNoZYBqWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922136;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=BZqCcW28H6FGQ0l9i0PkI427OOHxpAJBcVHujIb6PVE=;
	b=VfIRNgD1KR72Qs98/bonzlLEbyVYBFA6cTc1zOUVjjq8I30fXWYiVjpDgn4xXCeblN5i
	 M8GhB2UOOJ+yvkwV7BgrWrBTqFCJJb+e7zgDXUUOggO8eIMDZGu6QAoPbQzT4TpFIxOXO
	 GuNH5aL1sMC2pz5HOop62eOMhue5ZAoJ0OKkbebSsewfarcmiY9o6ELGewSKm4WwNDs4B
	 OEyv02f0bZWQA1cBMz80BUfJyoyzGZe5HRscu5Y4qmYPOaEK/ygumHhzR+HpEt2aPN4Vh
	 Bn1HDuTg/WOwJvV9Suf32SBC3aeA5dB8LAPBbjBONmJuhccPRNUHsIW7SemrHmQaX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.59.63
Received: from 4.mo575.mail-out.ovh.net (4.mo575.mail-out.ovh.net [46.105.59.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F88A606A6B1
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F88A606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.54.112])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4k1srK1Zq4z5wj2
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:29 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id F2704C00DF;
	Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T7
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G005caa2ab6a-1436-4911-a0e6-64635ea8f577,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v5 6/8] iio: core: Add IIO_CHAN_INFO_NODATAVAL channel info attribute
Date: Sat,  2 Jan 2027 21:35:42 +0100
Message-ID: <20270102203544.8354-7-ardox@axos-project.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102203544.8354-1-ardox@axos-project.com>
References: <20270102203544.8354-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 6886285307898358506
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2dCDCbsMSgGEZQnSmTzW5cYJXhKpOOOeJAVcY5WI5mSAebopk1pANVwT5649jOUcSNFVnZyIb/TuNMwYvVRVRRJz383Gku+49pH1cJCh0SgUWXDLYFAJKG4JYEBWRJcvbp+Dp5yETA99EVayIBv+rSv8BZt37U7dtdsz77WRX3wZl6mTukhrbSslLJ5CqGhRs8/jMS3YINMF2+NcwAKGb1mqxus7MvvyVynqFGCMJME9ZwlgdJQFXOKophBW+iUo+HZ0TmL4BdRlEwl4jacIPT807zqt/AgC5ifTxRq3hB2gFEp5/1IJzNZ6H7x7MnyEFYiEGnxotzGh+c8wB6WTYcCQ
DKIM-Signature: a=rsa-sha256; bh=BZqCcW28H6FGQ0l9i0PkI427OOHxpAJBcVHujIb6PVE=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922129; v=1;
 b=e9hD7gN/FgML1dUVKl6Thh3pudmgF2Qa7nDbLv7P4hPh4cRBJaHAmUYiJxIjKoF6/ApMIt23
 M5KDYmyVwhGNQl9h07+HykQM16aPWtUxh953wxAGg2bfrfEOgUfd2cIscerzxVHSAuqORsg0MUW
 hPM6Wp8TXY5CLhkDfHy28x6I36RTcsLBTmTjVrMLPSMYFggCj7Cg4GLWSSwggpXLJ9EiAQHogOD
 GJIGzX8scHL5bRL1biVuunIxIJpwTKLqegQtJGI0umNoBmpr0koFiaCURPZxdGs5XPtk91W2UxB
 7ENegmKvqF2ewXdwEG+WAo59S/DthBdYEB2LDyC6r0BAA==

Some sensors (such as HID sensors using the NullState flag) emit an
out-of-range sentinel raw value when no valid measurement is available
(for instance when no target is detected by a proximity sensor).

Add IIO_CHAN_INFO_NODATAVAL ("nodataval") to enum iio_chan_info_enum
and iio_chan_info_postfix[] so drivers can advertise the per-channel raw
no-data sentinel value through the standard IIO channel info bitmaps,
and document the sysfs ABI.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 Documentation/ABI/testing/sysfs-bus-iio | 13 +++++++++++++
 drivers/iio/industrialio-core.c         |  1 +
 include/linux/iio/types.h               |  1 +
 3 files changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index a4f559572..7b65d5eab 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -1655,6 +1655,19 @@ Description:
 		indicate closer objects, and vice versa. Units after
 		application of scale and offset are meters.
 
+What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_nodataval
+What:		/sys/bus/iio/devices/iio:deviceX/in_proximityY_nodataval
+KernelVersion:	7.5
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Sentinel raw value reported by the channel (via read_raw or
+		buffered samples) when no valid measurement is available, such
+		as HID NullState out-of-range sentinels when no target is
+		detected. Expressed in the same raw units as the corresponding
+		_raw attribute and only present on channels whose valid
+		measurement range leaves room for an out-of-range sentinel
+		within the underlying sensor field width.
+
 What:		/sys/.../iio:deviceX/in_illuminance_input
 What:		/sys/.../iio:deviceX/in_illuminance_raw
 What:		/sys/.../iio:deviceX/in_illuminanceY_input
diff --git a/drivers/iio/industrialio-core.c b/drivers/iio/industrialio-core.c
index a1acbf6ee..e94625910 100644
--- a/drivers/iio/industrialio-core.c
+++ b/drivers/iio/industrialio-core.c
@@ -199,6 +199,7 @@ static const char * const iio_chan_info_postfix[] = {
 	[IIO_CHAN_INFO_TROUGH] = "trough_raw",
 	[IIO_CHAN_INFO_CONVDELAY] = "convdelay",
 	[IIO_CHAN_INFO_POWERFACTOR] = "powerfactor",
+	[IIO_CHAN_INFO_NODATAVAL] = "nodataval",
 };
 /**
  * iio_device_id() - query the unique ID for the device
diff --git a/include/linux/iio/types.h b/include/linux/iio/types.h
index d8944c9e5..0bb1f82ab 100644
--- a/include/linux/iio/types.h
+++ b/include/linux/iio/types.h
@@ -93,6 +93,7 @@ enum iio_chan_info_enum {
 	IIO_CHAN_INFO_TROUGH,
 	IIO_CHAN_INFO_CONVDELAY,
 	IIO_CHAN_INFO_POWERFACTOR,
+	IIO_CHAN_INFO_NODATAVAL,
 };
 
 #endif /* _IIO_TYPES_H_ */
-- 
2.98.0

