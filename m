Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6385A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppGbP4le
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfQ-0006fv-VY; Thu, 10 Dec 2026 07:54:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfF-0006e1-Nt
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:29 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfE-0007h1-5m
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:25 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-385c497bf94so4540482eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907263; x=1797512063; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GrzGYIBtezwQuHcebKeZRI9Tz3xEoX9enGOvBBTyIMU=;
 b=ppGbP4ledbFGqeGY7dK+AFDSINySWUGa9/SUfn8t1VhxrDViNm6VR3ll3i7kcpvAvV
 1QWmJNExxzPIthEuWO0snc2dJQAmONy1RCR8plX0hT+kd34wGaGPg2/zh9gJ/1dnemId
 Q8QOAE/QtN/2v+jjD1MiusuF0G2VwJjsv86sumdeJ035EOLlbwCo1jIphcoEiFqWFIqZ
 uvUHFnMyXvThi9Skt4JDMFxBltBoPfkpPMazvwhtsqub380s5klTrriNZIShfhiZd3II
 jeMWGUWyc8nxmNnalrUWp2aa0+yNs7Xa9QecwwKx0HHb6aH0BZZLRpJSDrZVFtS0dSxV
 ZlTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907263; x=1797512063;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GrzGYIBtezwQuHcebKeZRI9Tz3xEoX9enGOvBBTyIMU=;
 b=vc87ToitgXLpx7CFksuXK5V5Wxlx1JdNWDxowsPvhVvvUif7btYjEp5MBCqIJJJP+r
 dP2VtvZ/Vk/jvzq2ySxqPmqNxtOMqMOkAj2pf7wl2ni/16GnIeeIkdM9pn1pjNE8aB5e
 GG4DL9GuxQCobtCIqqEVenEnA4thj2e19eu5Dkz3+LMes8PZX0bgsQmJBjYkdfgUNoNp
 Kr8Y0YwDlOr/uNOwdN4z/ZMG/cYGacNRC7L3HvmwZu7dfdgKtScETn1+cPPyfqLFK3Tx
 7Kzh8Dl/pUyUk/yd5kkmtCpch4opoX+pDUZixv+aLub16cNoUAaKlnfGQAoysXOzyh5a
 Dg7Q==
X-Gm-Message-State: AB4q+uGWeOSQC8Ms3C7WtDT1RjxQPnjZW/g9x37uJBqSiemGs49BmBme
 mXpsWOy+IVqm8jOgO+VpQWmV9OhHHJOLGs1y82oMO34epIuWcclOXv42bCkcIU6d
X-Gm-Gg: AZFdTZfjwuGpH5FZnuwLkgYHGqD41BUL0HsWmDfyhGQXUh+bx/r4CMcqFwL8k8dj+s+
 uRZmmMKVdOxaOrjSNUaOG2+KjGDj/MtPsEVO/KtxUjiahkYcwPQ53KoR9xVvaapThlIa3kNUeJE
 WTkBs9U47ec4kcGwmNb5YXlco93cOAHSNkh4dkNI6+wxhPXuz9a+5jN+M9oyQSh6XX3oNZJ6khZ
 AGIznTJTbD0XFOCs7cgE31CIeZn4vF4+vz2IHQVTb45fukfBl/1jaTKi5dzD7I9IN3kgn4BMcRW
 oRVGx5CUimChuQP5qK4l4pMsAZnIHv9EZJW+BXkHH40rsB+cJyLcx6O19MsKQqPtuWyn1agyZT4
 yDvhsGNbN+xTgurKRqxadhab7DJa9GhnZyt+03AuSpzGrLZYQ5K0f333cTJ3L0i90e61t6Mh0u2
 OsMtBOa4q4+Yp3W7mJ01E3RZdVYV/NDBPEcZkfLEjlnEdv+eYsuSrrLqg/wux6XGlQUZz1rIjal
 XTOWr2EAKRXnJIj6ZYvpyOM8Tg5N8HwqXm0YIKWaok8TF91ZXbXrCiUs3SaG5lC7jb9lQpZiIaS
 FZ575z1rB+/SyyudiWc4SQgD//zZ+lLNnja3YLv9OWx6UZjYcBOtOG5Bpv2Fy5/mPrsq3UkryJg
 vatUdS+fS4ZfXdvW14tU7Iefy5CVKhnNhHU1g9VwPJJayLRm2u1RRhpCSSxtvq3hNAcFTiKP/ou
 10vnjcg3AJVmNz3PoM5N/8faM+/fBwZb+WrA1Wl5kX6Qmt70lVilTBR7uNWFGnblUZTbomVaz0V
 98=
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id
 5a478bee46e88-389bc408b77mr5639604eec.2.1796907262422; 
 Thu, 10 Dec 2026 04:54:22 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23c2fsm20404220eec.7.2026.12.10.04.54.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:22 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v5 2/4] hw/net/can/ctucan: clear RXNE when the RX buffer is
 released
Date: Thu, 10 Dec 2026 18:24:05 +0530
Message-ID: <20261210125407.8581-3-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
References: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CTU CAN FD datasheet (v2.7.0, section 3.1.5) describes STATUS[RXNE]
as "RX buffer not empty. This bit is 1 when least one frame is stored in
RX buffer." Section 2.10.6 says about COMMAND[RRB] that "After flush RX
buffer is as-if there are no frames in it."

The model drops the frames on COMMAND[RRB]: it sets rx_cnt and RXFRC to
0, so RX_STATUS[RXE] reads 1. But STATUS[RXNE] stayed 1. The model
cleared it only in the RX_DATA read that takes out the last frame.

Clear STATUS[RXNE] when COMMAND[RRB] is written. I checked this against
the datasheet v2.7.0 only. There is no datasheet for 2.2, the core
version that the model reports, and I did not read the RTL for this
bit.

The qtest in this series reads STATUS[RXNE] after it fills the RX FIFO
and again after COMMAND[RRB].

Fixes: aa406e8b7ecd ("hw/net/can: CTU CAN FD IP open hardware core emulation.")
Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
 hw/net/can/ctucan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/net/can/ctucan_core.c b/hw/net/can/ctucan_core.c
index d9505fcb42..1bd82995a5 100644
--- a/hw/net/can/ctucan_core.c
+++ b/hw/net/can/ctucan_core.c
@@ -332,6 +332,7 @@ void ctucan_mem_write(CtuCanCoreState *s, hwaddr addr, uint64_t val,
                 s->rx_cnt = 0;
                 s->rx_frame_rem = 0;
                 s->rx_status_rx_settings.s.rxfrc = 0;
+                s->status.s.rxne = 0;
             }
             if (command.s.txfcrst) {
                 s->tx_fr_ctr.s.tx_fr_ctr_val = 0;
-- 
2.56.1


