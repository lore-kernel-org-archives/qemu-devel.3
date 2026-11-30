Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B61A606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P6/r9tdK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY16V-0000SL-BC; Mon, 30 Nov 2026 08:07:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xY16T-0000RQ-JO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:07:33 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xY16S-0004H9-3w
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:07:33 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so5390466f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044049; x=1796648849; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=75w4S45bTcZcpJnZO+BbDd1oqtpgLs+4G27TbI6cYn4=;
 b=P6/r9tdK6ngNkYc9AKRk+VCZrSGbf8bh+mpwY1+44+u+AojU8ztndRwuljvPUoppQe
 VNzB35zmj5RSc2+K9UwwXnDcApq+1b5i6n3NdumvqO//0VeAnBl0MtPp3lLQIJjoMD4R
 lVAbY30fmYnqZzlQ+argMp+wDWUGvu06UtJL5Pz1CWXKMswn2JkA4ytlbTbw3TYUd4P8
 vDagbLMiHLHtDlVioxlmqh9PitxgV+Ci93/bpBFmpjgTKuitwwYgOX4Q7Xo2HusNnPul
 /acQKSGq669vMlUpMNIYMd1kIlbIfg/3Zv0Rf2KUbfzANIAIhqVA22fyMQbpIddjeKdt
 ZhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044049; x=1796648849;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=75w4S45bTcZcpJnZO+BbDd1oqtpgLs+4G27TbI6cYn4=;
 b=Pz2DUr3us7g2xQCXYAN7Wuda33hSqa4+Iat/2J8Dez0G7MrFg9Za+hUh2mhlrarNHl
 X8JQ62ZVlf50XnnnglR2G//CsX3L8eBsH46VXkJ4nZ3vQgtIRSL4Lvb7hNRLA6ktSgfB
 HB4ch83+zjTdoSb2RcI+oQLBJhz/msxL2tYEK8YOZN+0A166RzBrOJNSgb2ed7yymV1y
 QRu/CTRHLNA2BHUe7p+IwfNybwH8/ZKsAfO5T9cz+34s/UMGZToLNDd9b7gXh3AAXq0c
 sVsoPYqkWp0jyJcDott3ZotQgIjBA/2DLfIytx3E+l5SUHmAP5/obkHVUHbCYV6EjzUY
 Yxig==
X-Gm-Message-State: APuU4Z9bPay/+/lQqC4gmVJbewv7igM2xUg4w1OgSIAAjz439ZQBbojr
 sJPK7XxdqDnTbKWVYdmKPfkS3hXwF+39GC1ZkryGELKLShPZtAFE1kuIoLIjPW4123ZVG6g4k3S
 5SdgFfqc=
X-Gm-Gg: AZFdTZelUQQxU+3wkP7P2QwUq1rTweSHAI1SlEOaPwPqREq8764/tsjOib7fs8RRxvV
 DLN7j/1LVeUWyJtuxm4yUEjykk+RZwh0JvxeECLnW4N8ppIa/2c7qTsSTo/3DLO047yZCA8kbwc
 Aq50vEFIhf8WWRFoUv8QFVmsYjr3mX9ORkM+gopWTDN5FxIdtjpgyOq02JSEXQh6SF6r3vobjju
 e8RBgeijBzuct7MtzUOFTMf+8/1PmxIagibc7jRzFILl78cybfRfrV0VSyr5fqzakOWOygWWS4x
 MwRJUUeCUS//taz80gVPqFwBRI0YKIYj62Zj+TElqojtWbiUpX3Cewuj21ZWHKBvapDM4MmtoYp
 I/ywyhwCY1X/tLTCWTQLgl98G2JVuHJQTqWgojw3JWZUjZa3RVtApzCsWSBDRS/hsHOXfycUvEa
 NAdMuzzMkMXVaGs/+4/mIMMr3Y+EDD2N5FsHL/6dQdl0SJbT7LujLEeyKqC2ABptVCLEN12CW1r
 gNn1ZiKZ7d2eKwHidCaVRDriT+7MN3aqbMisvd4gSNIitnhMA1EHxsAv683a6qDsWgbrhQBJY38
 0gHWO8OIVZNcD8xq1+TKQfEi5N4loRcwnf9CJpHM3QdL60irhCh2x2rsBHH5pk3Kz/0R6DLXoq7
 Av+/F2salZu6DUG911iVw4a17O7ywjBEs+D0EZPImWuuk3pCyf0c2bbBlTi6KoeX0Jnzxt28VKj
 8yR68zux/YnPPDeuzGh9rqyaK71zimUh/oimE829YRZ60rSC6DAA==
X-Received: by 2002:a05:6000:26c9:b0:4bf:2f73:2b55 with SMTP id
 ffacd0b85a97d-4bf2f732cebmr21693971f8f.48.1796044048457; 
 Mon, 30 Nov 2026 05:07:28 -0800 (PST)
Received: from ava.lan (athedsl-4431069.home.otenet.gr. [79.129.140.205])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dd55sm63150934f8f.30.2026.11.30.05.07.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:07:28 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Mon, 30 Nov 2026 15:07:22 +0200
Subject: [PATCH] virtio-console: skip NUL terminator in port name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAl1DWsC/x3MTQrCMBBA4auEWTuQn1bRq0gXMR11QDNlUoIQc
 vcGlx88XoNCylTgZhooVS4secCdDKR3zC9CXofBW392Llh88g8r686CSXKRD+EmumOOX8LgH3Q
 J8+StvcJYbEqj/+/vS+8H4hqWaW4AAAA=
X-Change-ID: 20261130-fix-virtio-console-port-name-32be73542009
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Laurent Vivier <lvivier@redhat.com>, 
 Amit Shah <amit@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=OGhhDUYpLyPWVR+mB/P6OvdrrYgW70rrD2uxO9r60Ec=;
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0VCYlFLUy9aQU5Bd0FLQVhjcHgzQi9mZ
 25RQWNzbVlnQnJEWFVQNndPbjBza3VKdjJYRDNIUmNjam4wNUlqCjRKN0t6emJWY2wrbitGSnJn
 cUNKQWpNRUFBRUtBQjBXSVFUTVhCdE9SS0JXODRkd0hSQjNLY2R3ZjM0SjBBVUMKYXcxMUR3QUt
 DUkIzS2Nkd2YzNEowTW5WRC9vRHkzTkRKS3FvVXNUaGxvOWpoMVcxWW83dzBidDhPdXVqZGtlRA
 oySUgvcno0elFJVGF0RTJMYnVtUEsyRExUM0JZS3Mrck9sOG5sTlFKOFZQTWs0ZXRob1JTUjBTe
 UFQOHlsU1N5CmxPTk1OZitnNm90Y0tuUmpYNGoyeFMxb2liNVJvYU5DMTNIZTRjUlVtRlYzR25B
 Z3FDalY1Uk1rR2NnTEpCb2kKVDlOcEU0OEJOUHhNU1BwZXpDdktBTHZoMGtWQ3kvZVF5Sm83SWE
 vTlBJdHhPQ1RmWXNlM2J2Tll3dXN0V2dNQQpMQW9XU1hBYkU4cVYwbzRuR010Y0tQNkQwbXBkTW
 kzdXhNM3pRMjQvalBkS3JGVnB0STlFUUhoZzBZRGdvWGJqCnRhR3ZhYktzd1FxOEpTVmpTUE0vM
 Xk2UGlkN2VVZityMXpZZzBQbDEvbUY3OFR1b2tpUUJ4OVFpdVFXWGVFcUUKK1AwL0VpamZnZkll
 U0VMeHN1L0NtZDNTUkl4N1lUWC9MMm1EZkgwTHBydGJkd1Z3alNTWjBYWUQrYTg1M2sxVgo2amo
 0azc1L0laMlV1MVZ3UTk3eUVyZ2lpVmNaSHhHbS9hNEhlSzVnOWw5ZDlOTmZ1dDh6akI0dWhEVl
 I3LzMrClFMWXJiK3FTSFdlUExsMnlCQzNSb1daVXZlNHhuK09MeVF0S2p3WlZYaEVITXdSVWFWb
 ldSR3V1MjdUS0gydjIKK2xlWXlhZG1zZ1FOcjNCL2ZmRmdPdlVHb1RpWXF4QzhGRVFZdi9QRkFM
 dVM5ZTdzU0tLU1l1YnhGSkFMVW5SQwovMGlOaXp5b0VPVXZjczNWT29OTDlFdzV1V1llMmV0Lyt
 6ODd6OTVFckxvZElLMm01NjA3L1NkUHdJcUM5MHFTCnU0TVVhZz09Cj00TEpTCi0tLS0tRU5EIF
 BHUCBNRVNTQUdFLS0tLS0K
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VIRTIO spec says:

   VIRTIO_CONSOLE_PORT_NAME (7)

      Sent by the device to give a tag to the port. This control command is immediately followed by the UTF-8 name of the port for identification within the guest (without a NUL terminator).

  -  Section 5.3.6.2 Multiport Device Operation

Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
 hw/char/virtio-serial-bus.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed840f2f0eb0bd47629 100644
--- a/hw/char/virtio-serial-bus.c
+++ b/hw/char/virtio-serial-bus.c
@@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *vser,
             virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME);
             virtio_stw_p(vdev, &cpkt.value, 1);
 
-            buffer_len = sizeof(cpkt) + strlen(port->name) + 1;
+            buffer_len = sizeof(cpkt) + strlen(port->name);
             buffer = g_malloc(buffer_len);
 
             memcpy(buffer, &cpkt, sizeof(cpkt));
             memcpy(buffer + sizeof(cpkt), port->name, strlen(port->name));
-            buffer[buffer_len - 1] = 0;
 
             send_control_msg(vser, buffer, buffer_len);
             g_free(buffer);

---
base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
change-id: 20261130-fix-virtio-console-port-name-32be73542009

Best regards,
-- 
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>


