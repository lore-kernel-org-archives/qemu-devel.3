Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF724606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OtGAxlYE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYxcC-0006GS-KW; Wed, 02 Dec 2026 22:36:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingbozhang@linux.alibaba.com>)
 id 1xYxcA-0006G1-JX
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 22:36:10 -0500
Received: from [115.124.30.111] (helo=out30-111.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingbozhang@linux.alibaba.com>)
 id 1xYxc4-0008PA-W1
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 22:36:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1796268946; h=Date:From:To:Message-ID:Subject:MIME-Version:Content-Type;
 bh=RUhVeP8PBvQx7Jry2cdoUllluqq4IPpOLuqJ7OWCxmM=;
 b=OtGAxlYEH9Jcs4yLB5WF3IqL18jBMacMMbXEfJAQrVt+VzkK3ClzVpINk3R+gUrgTP/Bu0mG9yNih4rjcqSQTuu9NEVno+qKIN88aGmMaqx+0mrhaMXCScqJ38CCyttoMZWbWar1G/yjP4InkYOuHvuGfY2A+l8g/ZRsN3kqa0A=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R201e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037026112;
 MF=qingbozhang@linux.alibaba.com; NM=1; PH=DW; RN=7; SR=0;
 TI=W4_0.2.3_v5ForWebDing_212D80EB_1796268425047_o7001c111t; 
Received: from WS-web
 (qingbozhang@linux.alibaba.com[W4_0.2.3_v5ForWebDing_212D80EB_1796268425047_o7001c111t]
 cluster:ay36) at Thu, 03 Dec 2026 11:35:40 +0800
Date: Thu, 03 Dec 2026 11:35:40 +0800
From: "QingboZhang" <qingbozhang@linux.alibaba.com>
To: "pbonzini" <pbonzini@redhat.com>,
  "mst" <mst@redhat.com>
Cc: "richard.henderson" <richard.henderson@linaro.org>,
 "jan.kiszka" <jan.kiszka@siemens.com>,
 "mohamed" <mohamed@unpredictable.fr>, "qemu-devel" <qemu-devel@nongnu.org>,
 "philmd" <philmd@oss.qualcomm.com>
Message-ID: <974c40e5-3f25-4f6b-bdb8-117a025cd0dc.qingbozhang@linux.alibaba.com>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2Ml0gaHcvaTM4Ni92YXBpYzogZml4IGEgZGVhZGxvY2sgYmV0d2VlbiB2?=
 =?UTF-8?B?YXBpY193cml0ZSgpIGFuZCBtYWNoaW5lIHJlc2V0?=
X-Mailer: [Alimail-Mailagent revision 64][W4_0.2.3][v5ForWebDing][Safari]
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
x-aliyun-im-through: {"version":"v1.0"}
References: <20261026162118.60423-1-QingboZhang@linux.alibaba.com>
 <a692e4b9-16a5-48a9-8d0d-78b989704874.qingbozhang@linux.alibaba.com>
 <a9edee93-9820-4da2-aadf-c2271e950021.qingbozhang@linux.alibaba.com>
 <57b77d78-8c25-49f6-8480-626c716ccc20.qingbozhang@linux.alibaba.com>,
 <c9a14633-ac31-4857-9d3e-f6364aa0b96c@oss.qualcomm.com>
x-aliyun-mail-creator: W4_0.2.3_v5ForWebDing_NjATW96aWxsYS81LjAgKE1hY2ludG9zaDsgSW50ZWwgTWFjIE9TIFggMTBfMTVfNykgQXBwbGVXZWJLaXQvNjA1LjEuMTUgKEtIVE1MLCBsaWtlIEdlY2tvKSBWZXJzaW9uLzE4LjEuMSBTYWZhcmkvNjA1LjEuMTU=XQ
In-Reply-To: <c9a14633-ac31-4857-9d3e-f6364aa0b96c@oss.qualcomm.com>
x-aliyun-mailtrack: {"foreign-track":"0"}
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.111 (deferred)
Received-SPF: pass client-ip=115.124.30.111;
 envelope-from=qingbozhang@linux.alibaba.com;
 helo=out30-111.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
Reply-To: QingboZhang <qingbozhang@linux.alibaba.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAyIERlYyAyMDI2LCBQaGlsaXBwZSBNYXRoaWV1LURhdWTDqSB3cm90ZToKPiBIaSBRaW5n
Ym8sCj4KPiBPbiAyLzEyLzI2IDA0OjUyLCBRaW5nYm9aaGFuZyB3cm90ZToKPj4gSGkgUGhpbGlw
cGUsCj4+Cj4+IENvdWxkIHlvdSBwaWNrIHRoaXMgdXAgdGhyb3VnaCB5b3VyIGh3LW1pc2MgdHJl
ZT8KPgo+IEtWTSB4ODYgYmVsb25ncyB0byBQYW9sbyAob3IgTWljaGFlbCkuIEkgZG9uJ3QgaGF2
ZSB0aGUKPiBzYW1lIHNldCBvZiBndWVzdCB0ZXN0cywgbm8gZW5vdWdoIHRvIHRyaWdnZXIgdGhh
dCBwYXRoLgo+Cj4gUmVnYXJkcywKPgo+IFBoaWwuCgpUaGFua3MgZm9yIGNsYXJpZnlpbmcsIFBo
aWxpcHBlLgoKSGkgUGFvbG8gYW5kIE1pY2hhZWwsCgpBIGdlbnRsZSBwaW5nOiBjb3VsZCBlaXRo
ZXIgb2YgeW91IHBpY2sgdGhpcyB1cCB0aHJvdWdoIHlvdXIgdHJlZT8KCmh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL3FlbXUtZGV2ZWwvMjAyNjEwMjYxNjIxMTguNjA0MjMtMS1RaW5nYm9aaGFuZ0Bs
aW51eC5hbGliYWJhLmNvbS8KClRoYW5rcywKUWluZ2Jv

