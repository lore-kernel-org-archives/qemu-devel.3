Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A73F606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gQ2j4hBz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkR-0002uc-Aj; Mon, 21 Dec 2026 06:40:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkL-0002ty-2G
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkI-0007Zr-6b
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853200;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WVXBS8432GiuwyorYwrql2kQ9wSNgHtQurFAFYDonaA=;
 b=gQ2j4hBzMhITEum/jIxX99Gr2GADnvT8UOyltmZ4CFSlN/q6NveooiCStBFsLWWjd8xO9b
 Y50hMGe9w67C6KiIcYlLPP7tOUZkt5S8VTrSZZSsydxxZR+1OuQbhmSvpsHU6o7EfKP9+M
 RV+ol+1/bmXey+id/zn5b6RBkkvtR+g=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-552-loFXGtm4Nquo__CMePfkmg-1; Mon,
 21 Dec 2026 11:39:58 +0000
X-MC-Unique: loFXGtm4Nquo__CMePfkmg-1
X-Mimecast-MFC-AGG-ID: loFXGtm4Nquo__CMePfkmg_1797853198
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E2609195608D
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:57 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3C1C81800BFC; Mon, 21 Dec 2026 11:39:56 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 14/27] hw: add 'secure' marker to built-in devices for
 loongarch machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-15-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-15-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315049.2414377.15428251152176423066.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=294;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=QWYMXeFsmzeiOr+KGKKxFFCxYQnid+IHGILjA7QRlUg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iufmDVgc6Gz2G1YKlO4F64lgCXJIgcS+oN
 HLiwVGRtf2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5cQYD/9YY/p+ImZmQVdo14o5NnaitcKl/1xs9SONqov3EAHiwqoM3+mT6NS5MIZZHFki7iKigEe
 0B/22yjaaaxJp9bHLVuy+0Kbw5fxR9bGN7ysnJ0e8YcycbgQMbp2o1YtNb7xTcoDKCYMhWPoG0K
 lQlK28kOD0nM1L7yjkoV75UqJ8X819gm+1aM88n3dgd/7yTsVKNVo86kNh0eWzCqf1n6B3vaFWj
 Ez4eZRDC0glsOv+z9NNdYelVR7cX/6KN+3GNYEmF0SiFdM9hsre4U55HJ/owabI+7c9opqYYGTR
 PIxMkXp6mEWGB8rqQWqapexJNgKItN4FJOoO5y/wxKCrK3cMt7yulgDxRJFoX9ClRquJbUdYCIQ
 PfllIg2BQidhoXOZ2ZhU7IGlHSFEy/5HMrS7fl2xMkrxnjjSDlorXFY5q7qzBYM/4vtExN/VAIr
 gSbhNDHe8U4QQbVfxs1+761I/XJAFcOoiHGIIPTux1G3i2syHsXEdLOdSNYxfvdEeyt23BmZBvi
 0zAO2Sj4qQtwRZfcbF779ZAqXUHEaE2U5LY8vf2SBjsk+CH7ycAGRf3rcLhnpvXUCS1HJ5N8e7k
 B/2gfkB6OmXt+ZJ1U+yTGPGTWWiIAH8CwuE3yakzrrKFKpCkRmPCZ1XICQclSZletPHYWP2ak4N
 t3w5SBTuGe8hxKA==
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

On Fri, 18 Dec 2026 11:16:51 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Mark the devices built-in to the various secure loongarch machine
> types as secure.

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


