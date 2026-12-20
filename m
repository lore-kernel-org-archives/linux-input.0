Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750164;
	b=D1gL0KMs2v+LxvvFpnCeCRI2x5kJF0OzLgUY2gvsKMcZv0noG8o2sB1rMYy4gDxkMyK/
	 TMhdXE4xViJDMeS+t6ZzyUPCvKMWgcub16+V82MsPrBERvLq5IAYLGu1LVtDBh4OeyLGJ
	 UMhBxVTlb2LsNAdDMiHsVxSqIRnEpG9WH9A2V3esq5tiEGec49KX+6C9/SxV78lQOtk/6
	 v+v0UUedrxNCsWo7RDJqy9MUxb9iUFJmTkElIqKitRJDdgf6CSaRM1hmTiktpKW1OeHPu
	 Nugos9gC4NnjgjI9wT5ElQJ0+2iapB5HBNut0m6pykCSEpkzAFVv2hY167xiL8FND5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750164;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/K5l6wRXjCG/Jer+2oaEpqw8YxOvINF8eWZnBCKGjgQ=;
	b=wa0t4l3lm9yWkqe9zkgGzfAHjrkl3ELZ80hRqBcusiGDaTzZTKhQfwgxsS4JdNl5osH4
	 pMUMb9rT17TS61zM0ZkI94z8/EyL47EiziAwnJkMYMH/vmNAWtOV4vjBV+FFHvfWuz/9Q
	 2TZbvA1E7examzd2E9+2TWlnq6hcYBTQd97W112HlMY3mJKpOfcggwJEkR6sSsPQgIJhP
	 RumrWwW5cABhDvsePdAanRU1jGjHMZZ7ey4iNxDXbGv5SeyZYV6+pSkBEaUkprdUoR3Aa
	 hYMB0JO6n7lJ18uMpshHbvvU0KskOVdoVHxoiuNFKdLDwrIiGd/1m+2rbFJlOaR9Vtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fub9BIXE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CD360A261E;
	Sun, 20 Dec 2026 07:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fub9BIXE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750164;
	b=qF6oprAgoPydARA7pFXolcUjsiPQ59GS91wq6nnqqZ16U47xBXqkDoOgjLIEipkY8+95
	 t9aajOaiV514OgiJiroL8po9yPNl38woFHW8YOoiCnVt/9gt8yYiVaJKVWIPvib9d++q5
	 IZUpajP1PBboaMvQ3nM9pLdMhI11iAf5emI328VtWBLbY/lWJsmepeSsf4vXfREioqUT0
	 tJDZELjWamanKdNdBNRz3odPGi7Ged6jGKLIppXeMQkrE89Ge4Wc/xLwq/2W7QvA+VVg5
	 NBhkbf5oJHv8moVvq6J7/HO7SZFHBKr3lXQ8CKKADo70QAnM9lgQcjlTqviGyEuaE6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750164;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/K5l6wRXjCG/Jer+2oaEpqw8YxOvINF8eWZnBCKGjgQ=;
	b=I8UYLPi/2xgkm8IS6n2+zFRRyMjTNatZR0nvUK+QWcQhX4dZMdT6Cflou363ROJAVhpq
	 4VrefZSjwK9g6w9NiGmrSEWA2yteHpO2jN3ssAHg9D2biQ7EGfQRVTkT3TBLIaNpPRhr7
	 +e9rJap+Fw0CrJbn0qFa0lwZR1fiIMmDAEDE6N6vwqEboSnhgT+rXw2ikGqBj23P6/s8X
	 sFHGw8ifj8PGOo+oSCLK+K+jLP/WWsqbQR8cT+hPJuyBvasOGnUgVODOiCLltMHgfdCv9
	 JeUJAfDxTWmR25xIwsVtDq5uyOFjrzbcfEmdZ2aoGe7BtoB67Ma1qeqhLFEX4Vy8CrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C39EE1F000E8;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750164;
	bh=/K5l6wRXjCG/Jer+2oaEpqw8YxOvINF8eWZnBCKGjgQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fub9BIXEwwD2DRjLrk1QERTHL0Gk9vCCo72jn5Q0dUNvXwTVvoNxfCA2qYlIoiuZF
	 PMhSB3gENF1llD4PKG9p28DwbUEBXQ5ZYED5zV3vVxfg3+JyNSFrrv+N6GTGMZgdqf
	 1J3El0KOOPwpeGDbmkzhMgju6LNEHbNUuHzqx1ILFlJDAc9PThHIhRjlelP8CBqvgR
	 YCC+Tt9NBaIorskcF4MKmqxLi+kP99QInb9N2OnawDzoecQyAvQMiW478IZr9xnc9c
	 a/54O1zoOZRo0k2bov42qLWyHIPeMO0ECHlS5F4iG26MbysNNLIVoQZ+ldnRsDJiCh
	 tyhJpgqcRrsag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4746B55B72;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:36 +0900
Subject: [PATCH RFC v4 06/13] clocksource/drivers/timer-at550: Add SiRF
 AT550 system timer driver
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-at550-rfc-v1-v4-6-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
In-Reply-To: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
To: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev, 
 Yuugo Yoneda <yogo.0917.sabu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=7033;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=8z7p+3jcSoTocX7chgRnnYQ9B7FEKk2fxbA/TWu0OUs=;
 b=UcK6oBS3U5FgZzpvNArt9c1PcKFn52qCvvs1t2e8/D/+1aqOhxH/WPKYzuE4b7nwym3s14hHE
 8IjFziAeqneA3G3thl4ck5SiAS8JvoyzH5Cxdf6KtMLiZkAYSRZm5/t
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

The SiRF AT550 system timer is a 64-bit free-running counter behind a
clock divider, with six 32-bit match channels. Match channel 5 can also
operate as a watchdog.

Use the low 32 bits of the counter as clocksource and sched_clock, and
match channel 0 as a one-shot clock event device.

The divider is set up by the firmware and is not reprogrammed, so the
counter clock described in the device tree is the divider output. If the
firmware left the watchdog running, refuse to take over the block, as
nothing in Linux would service it.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 MAINTAINERS                       |   1 +
 drivers/clocksource/Kconfig       |   6 ++
 drivers/clocksource/Makefile      |   1 +
 drivers/clocksource/timer-at550.c | 174 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 182 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3c5a814f2..d6ea4d946 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25853,6 +25853,7 @@ S:	Odd Fixes
 F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
 F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
 F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
+F:	drivers/clocksource/timer-at550.c
 F:	drivers/irqchip/irq-at550.c
 
 SIS 190 ETHERNET DRIVER
diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index da8348329..627f47ce8 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -32,6 +32,12 @@ config CLKBLD_I8253
 config CLKSRC_MMIO
 	bool
 
+config CLKSRC_AT550
+	bool
+	depends on ARM
+	select TIMER_OF
+	select CLKSRC_MMIO
+
 config BCM2835_TIMER
 	bool "BCM2835 timer driver" if COMPILE_TEST
 	select CLKSRC_MMIO
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index 464ec6690..c5760c91b 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_TIMER_OF)		+= timer-of.o
 obj-$(CONFIG_TIMER_PROBE)	+= timer-probe.o
+obj-$(CONFIG_CLKSRC_AT550)	+= timer-at550.o
 obj-$(CONFIG_ATMEL_PIT)		+= timer-atmel-pit.o
 obj-$(CONFIG_ATMEL_ST)		+= timer-atmel-st.o
 obj-$(CONFIG_ATMEL_TCB_CLKSRC)	+= timer-atmel-tcb.o
diff --git a/drivers/clocksource/timer-at550.c b/drivers/clocksource/timer-at550.c
new file mode 100644
index 000000000..5dcf0dec2
--- /dev/null
+++ b/drivers/clocksource/timer-at550.c
@@ -0,0 +1,174 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SiRF AT550 system timer
+ *
+ * A free-running counter behind a divider, with six 32-bit match
+ * channels. The low 32 bits of the counter are used as clocksource and
+ * sched_clock, match channel 0 as a one-shot clock event device.
+ */
+
+#define pr_fmt(fmt) "at550-timer: " fmt
+
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/clockchips.h>
+#include <linux/clocksource.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+#include <linux/sched_clock.h>
+
+#define AT550_COUNTER		0x00
+#define AT550_MATCH0		0x08
+#define AT550_STATUS		0x20
+#define AT550_ENABLE		0x24
+#define AT550_WATCHDOG		0x28
+#define AT550_DIVIDER		0x2c
+
+#define AT550_STATUS_MATCH0	BIT(0)
+#define AT550_STATUS_ALL	GENMASK(5, 0)
+#define AT550_ENABLE_MATCH0	BIT(0)
+#define AT550_DIVIDER_MASK	GENMASK(15, 0)
+
+static void __iomem *at550_timer;
+
+static u64 notrace at550_sched_read(void)
+{
+	return readl_relaxed(at550_timer + AT550_COUNTER);
+}
+
+static int at550_shutdown(struct clock_event_device *evt)
+{
+	writel(0, at550_timer + AT550_ENABLE);
+
+	return 0;
+}
+
+static int at550_next_event(unsigned long delta, struct clock_event_device *evt)
+{
+	u32 target;
+
+	writel(0, at550_timer + AT550_ENABLE);
+
+	/* Update MATCH0 first, so that a match on the old value is not left pending */
+	target = readl(at550_timer + AT550_COUNTER) + delta;
+	writel(target, at550_timer + AT550_MATCH0);
+	writel(AT550_STATUS_MATCH0, at550_timer + AT550_STATUS);
+
+	writel(AT550_ENABLE_MATCH0, at550_timer + AT550_ENABLE);
+
+	return 0;
+}
+
+static struct clock_event_device at550_event = {
+	.name				= "at550-match0",
+	.features			= CLOCK_EVT_FEAT_ONESHOT,
+	.rating				= 200,
+	.set_next_event			= at550_next_event,
+	.set_state_shutdown		= at550_shutdown,
+	.set_state_oneshot		= at550_shutdown,
+	.set_state_oneshot_stopped	= at550_shutdown,
+	.tick_resume			= at550_shutdown,
+};
+
+static irqreturn_t at550_timer_interrupt(int irq, void *dev_id)
+{
+	struct clock_event_device *evt = dev_id;
+
+	if (!(readl(at550_timer + AT550_STATUS) & AT550_STATUS_MATCH0))
+		return IRQ_NONE;
+
+	writel(0, at550_timer + AT550_ENABLE);
+	writel(AT550_STATUS_MATCH0, at550_timer + AT550_STATUS);
+
+	evt->event_handler(evt);
+
+	return IRQ_HANDLED;
+}
+
+static int __init at550_timer_init(struct device_node *node)
+{
+	unsigned long rate;
+	unsigned int irq;
+	struct clk *clk;
+	int ret;
+
+	if (at550_timer)
+		return -EINVAL;
+
+	at550_timer = of_iomap(node, 0);
+	if (!at550_timer)
+		return -ENOMEM;
+
+	clk = of_clk_get(node, 0);
+	if (IS_ERR(clk)) {
+		ret = PTR_ERR(clk);
+		goto err_unmap;
+	}
+
+	ret = clk_prepare_enable(clk);
+	if (ret)
+		goto err_put_clk;
+
+	/* The counter clock is the divider output, as set up by the firmware */
+	rate = clk_get_rate(clk);
+	if (!rate) {
+		ret = -EINVAL;
+		goto err_disable_clk;
+	}
+
+	/*
+	 * Leave the block alone if the firmware left the watchdog running,
+	 * nothing in Linux would service it. The divider is not reprogrammed.
+	 */
+	if (readl(at550_timer + AT550_WATCHDOG) ||
+	    (readl(at550_timer + AT550_DIVIDER) & ~AT550_DIVIDER_MASK)) {
+		pr_err("Watchdog running or unexpected divider setting\n");
+		ret = -EBUSY;
+		goto err_disable_clk;
+	}
+
+	irq = irq_of_parse_and_map(node, 0);
+	if (!irq) {
+		ret = -EINVAL;
+		goto err_disable_clk;
+	}
+
+	writel(0, at550_timer + AT550_ENABLE);
+	writel(AT550_STATUS_ALL, at550_timer + AT550_STATUS);
+
+	at550_event.cpumask = cpumask_of(0);
+	at550_event.irq = irq;
+
+	ret = request_irq(irq, at550_timer_interrupt, IRQF_TIMER,
+			  "at550-match0", &at550_event);
+	if (ret)
+		goto err_dispose_irq;
+
+	ret = clocksource_mmio_init(at550_timer + AT550_COUNTER, "at550-counter",
+				    rate, 200, 32, clocksource_mmio_readl_up);
+	if (ret)
+		goto err_free_irq;
+
+	sched_clock_register(at550_sched_read, 32, rate);
+	clockevents_config_and_register(&at550_event, rate,
+					max(32UL, rate / 10000), 0x7fffffff);
+
+	return 0;
+
+err_free_irq:
+	free_irq(irq, &at550_event);
+err_dispose_irq:
+	irq_dispose_mapping(irq);
+err_disable_clk:
+	clk_disable_unprepare(clk);
+err_put_clk:
+	clk_put(clk);
+err_unmap:
+	iounmap(at550_timer);
+	at550_timer = NULL;
+
+	return ret;
+}
+TIMER_OF_DECLARE(at550, "sirf,at550-timer", at550_timer_init);

-- 
2.56.1


