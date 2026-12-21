Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08B7606A684
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hFw5vLGk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbju-0002mW-Eq; Mon, 21 Dec 2026 06:39:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjj-0002lj-GX
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjh-0004Mf-TI
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853164;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bGv2Ow3QpISZzP5UURhASHa9DPW7I8pmjUPYzhP3T28=;
 b=hFw5vLGk3zs6RMhL9qkoDYl92G7nElf8BdLeFaXwRHD9MLhXRTpkL3YEQJhqqyQSUw7Kvw
 Vt+dcawY3VoiA4sYAJ2vmz80EnJzyxDIm2fzs/MQZxFDQai2pujul3MyTV4nNqulOxNb5L
 6q4kgwROLzaQuylYE0vY9scFd5NVjQg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-633-bo8wEtgxOuyCzO-Xb9GcLg-1; Mon,
 21 Dec 2026 11:39:22 +0000
X-MC-Unique: bo8wEtgxOuyCzO-Xb9GcLg-1
X-Mimecast-MFC-AGG-ID: bo8wEtgxOuyCzO-Xb9GcLg_1797853161
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7F441195609F
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:21 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9D0961800352; Mon, 21 Dec 2026 11:39:20 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 02/27] docs/system/security: remove list of accels/machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-3-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-3-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315035.2414377.3303759492292946109.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=641;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=V8WLR40y7NlpsJvPPn22rzzJjiGxRonMwqgNl9VFQNA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/hAuyDg2Lna3UsjFULNi3rMWiDXDaY4GGYs
 h5oQfMhAsuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4QAKCRDa6OEJdZac
 5aDND/424cPzydK178unb1Mo3hi6YJllrCKGEZsu/lLU1aVLEslSGTtTK6TNrR+kmaRUcTGDZg8
 j+FzOKMijOc8Ic5VIYQf2gYaC4F6gv/bYS+J4KM+hgKsJjIvb3luUUWoCeQwC0V9sDtPhtnn8AV
 MxG2cdsNjXrAjt5A+PUconz6pR8sMPg9RBlqDPWvC6CdyR3/VJIUCkkgV15Vdb7JSnu/aVOisSK
 L+ypkv2+CvQJ5+yeGsqBlGRxanCumsTt0iKFt5y8cStbDhcukRRiIysSu8l3sO8V96IR/orvbTB
 brL8Q+/m5Fd364b/Alvkt04IY45pVxtTE/dXJOMqdQjdMREH+a7/qT2Eompu84M2K7vhAeRcXij
 +d0B0pw5H1B/ZMVrhNih6LdZq/IK43w4d1ZBvgHVo4TFOu2M2FK/1WHll4Dr72ppBrGezh5zI6R
 evaM8DmkqQgh2b14Rl+hdX6TewIppEwqRWmRLjBxErk0Y+3RJXshRT33YNkUrGJOAdS/w//2LCi
 BV4qSVeTvf8lip0vQOALj9cKl7JTiRBK+TlgzibopeNze1/eaOaieVKCd0jvPnxTN2UcugTaYQ1
 yWq0KHo4BTAPITWgfWQaFSy8bNmb4kLqaBFUkAKT+sE5PsbAa+WBtXC5MX3g1vDJK6qjZRl/sdV
 3qcAS+R50zFJfoQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

On Fri, 18 Dec 2026 11:16:39 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> The KVM and HVF accelerators are used as illustrations of
> virtualization accelerators which are secure. In reality
> only a subset of our virtualization accelerators are in
> scope - Xen, KVM and Nitro - the others WHPX, MSHV and
> HVF are all considered insecure.
> 
> A list of machines is given per architecture, while there
> are no incorrectly included machines, it does omit some
> that are in scope.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


