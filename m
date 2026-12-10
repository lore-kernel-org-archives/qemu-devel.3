Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613EC606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JVAxGVjL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdks-00040r-4B; Thu, 10 Dec 2026 08:00:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdko-0003vL-S2
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:11 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkl-0004Y6-K4
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907607;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=drVsNUSmOIvmTvx4mi4py/XV7gb/1Vz69rp5Ov0NQVk=;
 b=JVAxGVjLEZMSPiTBpDBPucir3617RoWlxQVuyPMsF4sLMLrYhjzekO6AIvPNn/d6kbjL7y
 ErMnScP0xJUq0iXUCxPHRxA4jY/rpyn1j2epml9C5EEswUaf0Ap2VReQ2vImVbz6rFFJYx
 ittYKVn4Q+Yf5qLny0iF0yEcAyaaKy4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-94-YahjAdzlO-6oJlQcNyIOlw-1; Thu,
 10 Dec 2026 13:00:01 +0000
X-MC-Unique: YahjAdzlO-6oJlQcNyIOlw-1
X-Mimecast-MFC-AGG-ID: YahjAdzlO-6oJlQcNyIOlw_1796907600
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3DAE0188FD99; Thu, 10 Dec 2026 13:00:00 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 02C8E180029B; Thu, 10 Dec 2026 12:59:58 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:08 +0400
Subject: [PATCH v8 12/22] docs/interop/vhost-user-gpu: document replies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-12-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1513;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=r36FXO2hEG2tYtGxpjg57EATwLWIblJwPtdmKPj11SA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkXnDJBP1JoNXh8AxYWdVibKC/1sU/ynUvU
 GALCUviaACJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5Y+cD/9huIOszuK7EJFFqsFWGO1sQn8T4mqPz8zlHvN4+RWoMpC3cj66yLMdqoY2jvxDY4M7uzr
 YtdNYygYfNyNrt/091B0ZgQdZ8zUK6RlZV5UVSa3uwHvg2y+dxzpcDNlbdrlEGqhTtejEg3EmDR
 Pulhta98mGKAGFSwc51DjDeudYTjaT2Nb3ER92PTALvJ+JSGFRRGWaM2F3/8nTUYhCdil5Ps74A
 54yt1O2ekKYYeBnTgj2f+/LWrZ7BUdnWp9d52Z8KjeedcsV1SOV0Ya5NgmW7GAWNiI9hpLqwwqF
 TM32mAX302W+OCBg3Iq+BsCS3G6vPu0Vs8iO+N/SYsK6YfSVqIV3Al/dUl5Kjij1+0jWsQMf5er
 x11SZbvcvTfSg9kAIRVuszbpff0Jr+hNDOo8vfoYaE86Z2+kUbHSmYMaIjnLhkFmg12Ok828OwG
 6sj6sm83YkL0GJpfGiD33ayIRDT5c4zvfr2N2en1BEUMDlqJgmxxgkYP2Zfm7hJPtlbQ8xwo20n
 gKJVLURRqznhSQrGJ6sDYVh3L6McaszFGw4gV4UpkbPxBBDWxNHhYGMIWXtFLVNJklMuTUkEwIa
 5OHF4gAmRSfawsbC1pNV8lg6ggR9GheDSLQPnNgBPhoFiFP91BxXhqprGefApgAuP0px8C99EI6
 FzHpEct6r52h6Fw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The protocol does not say that a request with a reply payload must
always get a reply. QEMU did not reply to GET_EDID with an invalid
scanout id, and the back-end, waiting for it, stalled its control
queue.

Require a reply to every such request, in request order, and report
errors in the reply payload, using the virtio-gpu response header type
where there is one.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 0c9aafb1b46e..ef8d1c004e1e 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -205,6 +205,19 @@ requests sent before the stop may still arrive after it. The back-end
 must consume and discard them, so they are not taken for the replies to
 later requests.
 
+Replies
+-------
+
+The front-end must reply to every request that has a reply payload,
+even when the request is invalid, since the back-end may wait for it.
+The reply has the same request type, the reply flag set, and the reply
+payload documented for the request. Replies are sent in the order of
+the requests.
+
+Errors are reported in the reply payload when it allows it. For a
+virtio-gpu response structure, the ``type`` field of its header is set
+to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3


