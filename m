Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1359606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LuDf3evQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gf3P7/SM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLhd-0008B8-Eu; Tue, 01 Dec 2026 06:07:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYLhE-00084B-FU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:06:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYLhB-0002LH-Tl
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:06:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796123207;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lAkAiKshaSTYedzly6+JWIwkcXLWtImi99ybinWeplQ=;
 b=LuDf3evQdUGhIicLU65lENVYHaMNwwSDqRg3olvbMsPlfiZS0XhUaJU5ZLhluFaAVg5cnB
 YNtENuMqJQ9nGoDvu4qdd1HnElVY9dfAsJrRxpb/P4JFoEckOu7d6T4VtPx35itXjlrDgS
 6CWABwZNMWynDHLlGfxf2/DbIQDXb9E=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-_LDnWSa7NKO33HbjvqxYpQ-1; Tue, 1 Dec 2026 11:06:45 +0000
X-MC-Unique: _LDnWSa7NKO33HbjvqxYpQ-1
X-Mimecast-MFC-AGG-ID: _LDnWSa7NKO33HbjvqxYpQ_1796123204
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so35350445e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796123204; x=1796728004; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lAkAiKshaSTYedzly6+JWIwkcXLWtImi99ybinWeplQ=;
 b=Gf3P7/SM0xBPJ31+I3Vsp3MY8ALnzHdOjGRNxgHIMBGJK8Gh7Qfhl5plK69oRR4go3
 Ef6jNZFGtwA81POAouAIf/zWp0Vv6Ykaq+5/8DEIuG8KTFWBPMlai8oNYHTgVELLmdTP
 I+QiauY0eX1044JejRnZ692mt5c54I5v+NvuBXjlMe5d9idDjdqL0tp9dOMFlRIcp1ul
 6wo7cqAi0qv2RT5xBth8Fkx8XIz8wXYhGwm/WYkln/NvbXufIkWNeWg3pqmGuCQhH9qB
 XLgsQiXDT5Pw5Sf/LXie9I+PY9vlie/ptF3OC9FNZshd3dz6v/gZdoh3nb72V/058muw
 rYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796123204; x=1796728004;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lAkAiKshaSTYedzly6+JWIwkcXLWtImi99ybinWeplQ=;
 b=e+pCNEcACD+KQ5aI5dOKsm3Gyy3tcBW1zJN9X5tFmlfBI+uKO36LlFpvJA/oBA5el7
 gtE360xNI4i03j0lD8xTmlgyqvUMOVnLVcVkej/KtTXLnx5w+auKlH2/IiUyhb24T94b
 XqCZ2qrKmXAWADs4ZCIHXOJi4OQEZO9kOn4gcu4fbwrrzr6zoR+DCSGo9L3V/by5z4qW
 I+56K3wBxU4yHZsDYaQUwFerw39u1IAG+2eA8q0WZDEsQp2ykjnfEUwvqasGi1ZHvcpi
 wmNiEYU0XmRsqvkkk3Y5z2/5ikkYJ3jkgscYHIYzMT0Nzh0XecSlyt0mqaNtk33r+Rgn
 71+Q==
X-Gm-Message-State: APuU4Z/f+BAm3YWr9AQ1nB9+/aJWcbksgzM/dh9WO3DqwkTnP6QmVlRt
 FpMcWmroDT22B50YPuKNH9An5uGhunNyi5hrSXoKRIEgi2jQBoiZn4xqmoe6iQAleaNIvFweW7p
 z3R0uZAn48Nro+o/DNKne1T1AS1PFDW4DQwJexYm5IkjmoaAEcUuXbbub
X-Gm-Gg: AZFdTZeKw7p3bTaJBe0M6CEwupw43lCe+LgBh0TUhCb7snPLuRbaY0lIa9Q0IbkoDW1
 G/F/l75zS8q3gIn5puNZb89A77KCYtgCUfgCrdJHM3NP6bshmVMnrn4rOU7CPlyKKhYV+FJu24g
 Xrw684pwZs8HP3hTGDIaAbVJ/pByOmEvXNoEl/iRY7xhiO4mCe9niPmbTPpCn4GmOL7P2uQF/ri
 hRX+9qOaS1Pti2qOw5MUpsLhMAowY+SUtYPaNEXSOtmFo2jFwMXUAGv3nrfdCpCsgODNcT8RYzm
 45n2DgYB0sREmXbGp1PKJA3UJJMh3Cv3ladUopj6+R1n9kQ6fh7upGnFyN+Cyd2I2X1GT5hASCU
 6fH31Rp6SHxWrL0/mSKA7xKoEWpC3aa2E1+oF00FdMhb7AP1NmcoVHoCfCEN7FbnSkZo/5f0vY0
 e3KHrqKguR247FVg==
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id
 5b1f17b1804b1-4bb88810b2dmr710927455e9.16.1796123204125; 
 Tue, 01 Dec 2026 03:06:44 -0800 (PST)
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id
 5b1f17b1804b1-4bb88810b2dmr710926925e9.16.1796123203524; 
 Tue, 01 Dec 2026 03:06:43 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it.
 [82.192.139.190]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm1068862125e9.12.2026.12.01.03.06.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:06:42 -0800 (PST)
Date: Tue, 1 Dec 2026 12:06:35 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: kevinnguyen4221@gmail.com
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 vhost-user@lists.linux.dev
Subject: Re: [PATCH] libvhost-user: fail SET_LOG_BASE if mmap() of the log
 fails
Message-ID: <aw6pMns15KKt31_r@sgarzare-redhat>
References: <20261122-libvhost-user-log-mmap-v1-1-4ccf0773426d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122-libvhost-user-log-mmap-v1-1-4ccf0773426d@gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=sgarzare@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 12:25:34AM -0600, Kevin Nguyen via B4 Relay wrote:
> From: Kevin Nguyen <kevinnguyen4221@gmail.com>
> 
> If mmap() of the dirty log fd fails, vu_set_log_base_exec() only
> prints an error, then unmaps the previous log, stores MAP_FAILED in
> dev->log_table and replies as if the request succeeded. The next
> request completed with VHOST_F_LOG_ALL set writes through
> (uint8_t *)-1 and the backend crashes with SIGSEGV.
> 
> Leave the existing log untouched and call vu_panic() instead, without
> sending a reply. Setting log_table to NULL would avoid the crash but
> silently stop dirty logging, so a migration could complete with
> missing pages. The SET_LOG_BASE reply has no status field, so dropping
> the connection is the only way to tell the frontend that logging
> failed.
> 
> Also save errno before close(fd), which may clobber it.
> 

Should we add a Fixes tag and CC stable?

> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4793
> Signed-off-by: Kevin Nguyen <kevinnguyen4221@gmail.com>
> ---
>  subprojects/libvhost-user/libvhost-user.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
> index df21581033..f47612f9e7 100644
> --- a/subprojects/libvhost-user/libvhost-user.c
> +++ b/subprojects/libvhost-user/libvhost-user.c
> @@ -1159,6 +1159,7 @@ vu_set_log_base_exec(VuDev *dev, VhostUserMsg *vmsg)
>      int fd;
>      uint64_t log_mmap_size, log_mmap_offset;
>      void *rc;
> +    int err;
>  
>      if (vmsg->fd_num != 1 ||
>          vmsg->size != sizeof(vmsg->payload.log)) {
> @@ -1174,9 +1175,11 @@ vu_set_log_base_exec(VuDev *dev, VhostUserMsg *vmsg)
>  
>      rc = mmap(0, log_mmap_size, PROT_READ | PROT_WRITE, MAP_SHARED, fd,
>                log_mmap_offset);
> +    err = errno;

nit: I'd avoid the new variable, and just move the close(fd) after the 
if and after the vu_panic() call, but not a strong opinion.

The rest LGTM.

Thanks,
Stefano

>      close(fd);
>      if (rc == MAP_FAILED) {
> -        perror("log mmap error");
> +        vu_panic(dev, "log mmap error: %s", strerror(err));
> +        return false;
>      }
>  
>      if (dev->log_table) {
> 
> ---
> base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
> change-id: 20261121-libvhost-user-log-mmap-6f24f5fc1aab
> 
> Best regards,
> --  
> Kevin Nguyen <kevinnguyen4221@gmail.com>
> 
> 

