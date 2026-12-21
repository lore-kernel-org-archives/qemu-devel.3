Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E49D606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hfa3byMI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkA-0002qq-FM; Mon, 21 Dec 2026 06:39:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbk7-0002pY-FA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbk5-0006UM-TY
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853188;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=W354AposEQzzAkFPWNVCmzNsQiqWEp1kJe9XEelkgek=;
 b=hfa3byMIkPPx8Ds8eHuUJVZYyVksN7x7aXGcT2aGTDxk+so7kRPlufnq7P4snfUU/Kx07i
 vdYa3APV0kPEmNP5xRdI7f6mfvqhpCvxt8sICIEOAacNetbLJg1TA3jIrt9JpUgbhr35+A
 z5R7AwlKKfDMgmzLFcPU8fxth6qmqsw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-363-rf8g8RcpOfa9ClG6l1GE6Q-1; Mon,
 21 Dec 2026 11:39:46 +0000
X-MC-Unique: rf8g8RcpOfa9ClG6l1GE6Q-1
X-Mimecast-MFC-AGG-ID: rf8g8RcpOfa9ClG6l1GE6Q_1797853185
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AEDCC18004BB
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:45 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 080E11956086; Mon, 21 Dec 2026 11:39:44 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 10/27] hw: add 'secure' marker to built-in devices for
 x86 machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-11-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-11-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315045.2414377.3215944942627838293.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=291;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=gdf9SZslJe46JPkXQjNMVF1m9FvxDpcawG7au9Jr8u8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iaF7qhAhNd6Yk+ZKmUXLL2YeYFNl/h1nJu
 Sxn0kA8jbqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5cB+D/0S7ZvK5DNmeInaaW+JHsO8miqZFLrWGNyeiEq2QkLcmMse6o0uNxfdCL4QIA9b67gCRD5
 gPNRn4TtCa2SVwggFbPgvhDOUSkHSjjT6ZutbTqpLjdymdz7ijdhraKHwDTGoNq9pt0mCXdCS7c
 JCNOJCsv8vqDW0KNqNBEFNcmemxGaJrEgCK2oX6ra4W/D0EJ6JkR3v++RqRXZ3FrxmPbbqL4lZV
 HVLSEKHXuc7h+3u9IOAwSkSjzVxojOPdXa1+yWdMxo81h+7fdP7hPWfj0YskasPT2QCOGoxPdHa
 DakrpvytUh5cC+2qBvqSRKiyJucPh/3u+Dj5TgtNGi40devwpcxSLoF2ROh6XquIITZ8Ibh5tbh
 QILc+VSGTiLQPXVtCrfQ1RkWA4xCSvVnNdKrmDatK2YFjCVZ6rWsXEVNJzVe1mihpqO0IcQtsdZ
 flXlFbjLlXb/rMLPc3q+w+VhSBnctbXC2yegCsYln/Xsw3bWmtwKs88/tOtfGYQb24yDbuGdCgX
 9Nf1yRPk4qj5iFUbcBuP36fvHKj4FUkOAdvQlMmFxOWs3XoRrFg/TVjmZDOvJrDanxRKgBHemIf
 SiI2qyuD+K36d2L14v9O3HRikMOch16wh5A9Fe4nZhdHCJpweMQQ/I/XQa6Al8jCJpEuirlxvwa
 teCAO11eCXLWXug==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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

On Fri, 18 Dec 2026 11:16:47 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Mark the devices built-in to the various secure x86 machine
> types as secure.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


