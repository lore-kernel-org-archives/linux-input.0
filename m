Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925585;
	b=yjxO2AodI8R+r8xkkDEnxNYU0nPVCvYkeUIGZlXoQ2aUVdu5kEUxRT4U+vleYXocGqyn
	 lYt8QhBAOdwYfTjH2rjxqbJa9byHAAV+yCe+zyb7oIegwrW1Se92J2k1Q3AqJNWyKMasK
	 YlWKy7GtemJvsK48b7+qnzsGuHyfuI3TGxGHlj/9EavQVYDuwEDQ+AmfxyfhpABirBHDO
	 +0hsjMt3Cv8hgCD1w9NwVZ/rypwzxUlY+rYYM7o51fODcZhLryg3qtwRcDJZQm1IrdGjS
	 LxfBk3mUAGbcIbNoOkQKl9bWBXeySxiwLYGqBs00XjfkT0ECOEKzzMNoIDsB/6JbkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925585;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R7RDLxT8grDsM5TubaD9FWHaZ3Pb3P72lTBLaa/jDgg=;
	b=jCW+wG4Lg6fzPrdBOtSvRcRsSZidnJrVvMkZYLEV+9Hbh8itzhob/xhjvjDTkJj0/MxO
	 vj37oBKfaD6aY92GZPG4DJAfhvTvRylstwKaX0/UMq6wN29v/xeVK4SwtktNwyqvAnmQJ
	 AOe35rBeIhehgispSi6x0qNjWJk6qmK2MGUHxa9FezHZbZ0oTg6z4wl+CrkbkKh2ALRgL
	 NIWO1HRWrvNdsIyIFiYxDRYia4OcsuGcGh7HcBqW8ZGmvqrzUOpWCFUTDYIP6b8a+fl5S
	 iveujHrIuQu1jeiFJYizDjM4A31/sU9UIRo9LQiUDuDZn+KKiYfpQkTHwhbX8Iw3PdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kT+QvQYE;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365B9606A6B6
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 17:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365B9606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kT+QvQYE
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=20mhnqFcjxuK3aQvbRhaf1lAftJirzg2YJQ2zCAKp9Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796925583; v=1; x=1797530383;
 b=kT+QvQYEgo/wNo/HFCewtRZNrVk6SUv6zvzJlQ2H3e11PHXvoZ2RKWHYK692fmqzLkaMtQKF
 AYWV4SxsX9Nad+sT5vY5lUHH/IdzxaGtLXRU0MAHpICAF3TQ1SZL9Pva+ylKaiBa6aET+KHpvVP
 vAmINAuq9oQFU3/VB/1b/fpg=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f43996277c309e9f;
	Thu, 10 Dec 2026 17:59:25 +0000
X-Mizu-Trace-ID: f43996277c309e9f
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v17 19/19] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Thu, 10 Dec 2026 17:58:58 +0000
Message-ID: <20261210175858.68422-20-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210175858.68422-1-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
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

I already maintain the ASUS drivers in platform/x86, know these
devices well, have contributed in reviewing and bugfixing and have a
lot more work pending so I volunteer on helping making this driver
better: give hid-asus.c and its sysfs ABI file a dedicated entry
and list me as its maintainer.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8eaabe2747c5..3db68f13f347 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4316,6 +4316,13 @@ L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	drivers/hwmon/asus-ec-sensors.c
 
+ASUS HID DRIVER
+M:	Denis Benato <denis.benato@linux.dev>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-hid-asus
+F:	drivers/hid/hid-asus.c
+
 ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
 M:	Corentin Chary <corentin.chary@gmail.com>
 M:	Luke D. Jones <luke@ljones.dev>
-- 
2.47.3

