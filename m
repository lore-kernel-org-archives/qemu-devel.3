Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE056606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g/d4WTme
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkq-0003do-90; Mon, 21 Dec 2026 06:40:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkk-0003K4-9T
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkh-0001WN-MG
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853227;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3PVwydYbDaus4yq3RbZHMxbO8896s9qGBjtc8pI4lcM=;
 b=g/d4WTme4Y7qT1nZDDBIIPC0VLQ4sXk/x5/zHx13iAq1lot0w23HTszW14x4PrCs2GOvwX
 NqKEJA0d5amrgvbA1al+7UF5oGFWLaHMcVoajN/Ak7OIh6C4WHYO81c2GwfmfXhhwpH+OW
 sIxuYfv5qdZonyU4Jl0AB1ngiFa79mk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-518-WsuvCBeRPpe8m0jEbDTiEQ-1; Mon,
 21 Dec 2026 11:40:25 +0000
X-MC-Unique: WsuvCBeRPpe8m0jEbDTiEQ-1
X-Mimecast-MFC-AGG-ID: WsuvCBeRPpe8m0jEbDTiEQ_1797853224
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B760818003FD
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:24 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 100FF1800BFC; Mon, 21 Dec 2026 11:40:23 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 23/27] hw: mark interfaces secure if used from secure
 x86 machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-24-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-24-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315055.2414377.2236191765251497753.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=332;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=vxvnfpgVkhNqBYvytIK7VcTpupOd3ZpnKnUav0dzIg8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/jr+tUzRFxDhtM5C/PyHZO74P3Z4yvGBNZ6
 mzddtfT5LqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4wAKCRDa6OEJdZac
 5dHKD/wIL9sPFFX0gMDDQ8B/zpZsKTAmJuw5hBil+vaBDU5LQpSrSFF7ORdp+VuMdH2dMxUi7bB
 3/u8QAZZLnyiaMLtzlz7Tja1p66I+DbEQ8wH18KtCRdvPc30yyCT+WrlfslrSxn7BYMgOymhhGj
 +GVsCn12pvjE4vYvk0U0sdOu44s7i/NqCildyPJTh1IvikXwJdEHVgYbg0a94mTUG6W/UgYqmsE
 hDC+EDnvDdqwpmanVJkQQHuAU3M8u6xVZPVCZhmb4AI1ZxNX3GPuBpOBt1LnmurDeraF5zuaUH2
 F0Yl7s3IUixjCjVxTM6eECfc12JsA0Xp+0REp6rPGT86f/Udp6MuE2ZiawhWqehOI/m7VvYkiuK
 3wF8RlJzfUE0BniyMY5tsl7Q9OtyOt6cJfZxB0GNAfgDLd1vUF4EEIaXZgeYCK9vqpgIVHsP7Q+
 oGEhJmjPJVnD8wZWdA3rkeLqaER+k4/l2qk7js7zTo74yFQXXCUPjofI5TDmbXiFn2mSLTM2Qt6
 WdURlorTSRIKsA0/tMl1K23LAYOMeWOv6jKrGV5irLcQqI8H80HEej2lwqjNElsrrClzbGXO0iY
 iNUwmLJVSpbq1TOqxpYwZKyFZiYM+Xrz4lL4n3X21VyYfAI+YI9osl3H6mYGXSgzUXPkuolQCPT
 fT1w3b/GgPCkk2Q==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:17:00 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If a device is declared as secure and it implements an interface
> that interface type should be considered secure too.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


