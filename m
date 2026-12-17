Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FECA606A32E
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=sJVyOvHi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9lr-0005K1-03; Thu, 17 Dec 2026 06:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xe9lo-0005J9-SV
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:35:36 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xe9ln-0001Ss-7t
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:35:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=oIbk7IefbgEzXu0+lchhap3R8fiQ1EB5ILK7gwcjwnQ=; b=sJVyOvHistUH9VfrPhueEDu7Ly
 2hPtnw9JVn5qahT4Pz4If43C11fyuq2TpK0CioTcENV0s8T2KiCBNKkS9lXHAHL0aZC9ZDaJvShj0
 l+qjMSptbil0VmG2Y+fu409IE2dIvjbRIIJmlxvRgpsiZz2WrxHZtwJnGgrCkIkadd8e3MpHeqlwj
 yvwAe5E0KfoVQSPunUbnU23M59ihW2gGrp2DDLM0AgI54AgUj38c56cj9CWGxv850Zo5WhgLjezn2
 HwBmEX21uRKVwWeGrCZHCZAGD0s8RAlRV6oD/aKiw3JjLg4zSuIKFYPB4G0ripuuXKZvFLtIdTiqi
 xDRrKf3edXE7iWtFxraVQh+ueFIqoq7FEGYO3mgFFEAtaLVofDsFmIzsbaDJ3Uca3amADsSbTNxCG
 4AuNO3XRFG7CXv/UJqY5ouQZhhW6U53QuL5NXzeLdaIOo1+R2eChNUTy4f7rPlzbYsDdLXQIPs2nc
 80Gfn4L4kmye7Beyj2IIL++Yr1cO597PCf4FmJFh3N09SMz4Zqn+BNVsmRzXWsjlE8bg0qzfokvx7
 xfVrQD8y6is1nKXkn2T9ENwr+ulrvKB0sfP11iL4UJRrCD3zufhRpNGOJoOjKXwidcQOdI3lex5mB
 XVvmy0fVwRC3W2PKbeyHkUsBz0riNcrzz6fUF+uGs=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v2 2/7] libqos/virtio: split qvirtqueue_kick into enqueue
 and notify
Date: Thu, 17 Dec 2026 12:35:31 +0100
Message-ID: <2860945.mvXUDI8C0e@weasel>
In-Reply-To: <b5545df59ae20fb4a4542ced661f3b5207548c17.1796153898.git.qemu_oss@crudebyte.com>
References: <cover.1796153898.git.qemu_oss@crudebyte.com>
 <b5545df59ae20fb4a4542ced661f3b5207548c17.1796153898.git.qemu_oss@crudebyte.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 1 December 2026 20:36:17 CET Christian Schoenebeck wrote:
> Split qvirtqueue_kick() into two functions:
> 
>   1. qvirtqueue_enqueue(): add the descriptor chain to the
>      virtqueue's available ring, making it visible to the device,
>      but without notifying it yet.
> 
>   2. qvirtqueue_notify(): notify the device that there are pending
>      descriptors for it to receive.
> 
> qvirtqueue_kick() itself simply becomes a combination of calling
> both of these two new functions, its actual behavior remains
> unchanged.
> 
> This is a preparatory patch, the split functions will be used by the
> subsequently added 9p test case, which needs to submit multiple
> requests simultaneously to the 9p server within one single
> virtqueue notification.
> 
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---
>  tests/qtest/libqos/virtio.c | 42 ++++++++++++++++++++++++++++++-------
>  tests/qtest/libqos/virtio.h |  3 +++
>  2 files changed, 38 insertions(+), 7 deletions(-)

Any reviewer for this and the subsequent shared-code patch?

/Christian



