Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C0F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HUrafTsm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3Y-0005rT-QT; Wed, 09 Dec 2026 02:25:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3R-0005mZ-Q9
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3Q-0003yn-7S
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801132;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DqpfvIL6rtxsgwryq34caKVoH6kT7n3bjfnTRhRhRoY=;
 b=HUrafTsmF9KmfLfopRaxaO01PnGeNC7ztBcqldrNayvVxZSe/M4fe+K2f4ETc0Om8zIUYF
 4GUlI0IUfE4cwjhkF6RDlbze3TQ01WYCYVUVTKRcvxcsZ22DSDN8eWwYfGllq0ab9JNF2J
 pNCUbn+6Swb9ubVwz/L5Zds0i2+74dw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-O9GTBp4IP4KnVc5ZdJDc2g-1; Wed,
 9 Dec 2026 07:25:27 +0000
X-MC-Unique: O9GTBp4IP4KnVc5ZdJDc2g-1
X-Mimecast-MFC-AGG-ID: O9GTBp4IP4KnVc5ZdJDc2g_1796801126
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0FC901800648; Wed,  9 Dec 2026 07:25:26 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 321E33000B4E; Wed,  9 Dec 2026 07:25:24 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 10/16] net/slirp: record the effective host address of
 host forwarding rules
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-10-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-10-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108676.1222164.17662757371625915428.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2457;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=hqbfz5PBoKTFgBqjYdEpZfjH9kB2ogVuz2SMTIVirzI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCAUE8CBLAXlHBqWJuk2D79aCK95L/EoqAd
 W6LDrMwCEyJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5R0PD/wIndeTrJYxaTXg7puIgBNdwGKIY4xqdoQTXZbSN+MkPThqlKJMEK5INnKa4tLS1GIUKzR
 FbWT0IXGQdHvmE3MPfduGfWT9dANmdhv2MA2fsI+eGK1po2hdg2ptNxnF3Ao1GNFjQxoN3gdMcm
 tKRDK2DZDCembrIfxXZpNXwfqBQwi66UKlcE15Gf05PytpwB4pX43346TwgrL9gfBee1Qu4uXYp
 be2h62KozzWzPtsVts+obDbVDSPffdjHbUdjyhVegM4UrZSdlmG/YEu9Pgf4vxCXzSYy0aYy9V9
 d6YZqoYdP6e3qr06Sc5EHPcl6QyloSP4t6F6wivIscG3diswt+sPlv7rENYc3hGQCDXD+LBvYHv
 XxoZPVLArsC5suOuKWbEgkYYJa0DYsxhdRJMamgUFo7cqH4iCvJdNz9/EyqJvN2eV6TIL/hvOFl
 svCd+cEKzeE2Ng6tN6M2sSz8FIYw4sxM9LL6fsap5sHZ7BlTr8wD0uwtvzgFknUSGuNx1ude8Fc
 PIY8caYPQ9Ld5IyRWdPpF5eeEo6F4dytSb59quCsaFTvjltg9ptph50AHzLHKemHSLkzeeN1aAD
 rAIr0C5RCRyFoeWoqjRtLx5Y67eygpkio5P+GC4piJOwrtTdhFg/CJ3sFTQF4tvXvDuQ6rwerbG
 GsAm12tNnX0LaXw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A host forwarding rule with host port 0 makes the host pick a free
> port. This is the race free way to forward a port and is for example
> used by the functional tests. However, the port that was picked can so
> far only be found out by parsing the output of "info usernet" or
> x-query-usernet.
> 
> libslirp does not return the address a rule is bound to, but it
> registers the listening socket of the rule for polling before
> slirp_add_hostxfwd() returns. Capture that socket while adding a
> rule and record the address and port it is bound to, so that the
> recorded rule holds the effective ones. If no socket was captured, or
> on Windows where the socket handle can't be passed to getsockname(),
> the requested address and port are recorded as before.
> 
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> Message-ID: <20261204-adrianf-netdev-user-hostfwd-v1-10-4b4c3b50290f@siemens.com>
> ---
>  net/slirp.c | 32 ++++++++++++++++++++++++++++++++
>  1 file changed, 32 insertions(+)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index c566b0d26926..dac0a5642879 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -60,6 +60,11 @@
>  # define unregister_poll_socket unregister_poll_fd
>  #endif
>  
> +#ifdef WIN32
> +/* libslirp passes a Winsock SOCKET, not a QEMU CRT file descriptor. */
> +#undef getsockname
> +#endif
> +
>  static int get_str_sep(char *buf, int buf_size, const char **pp, int sep)
>  {
>      const char *p, *p1;
> @@ -110,6 +115,10 @@ typedef struct SlirpState {
>      GSList *fwd;
>      /* active host forwarding rules, as NetdevUserHostFwd */
>      GSList *hostfwds;
> +    /* listening socket registered by libslirp while adding a rule */
> +    bool hostfwd_capture;
> +    bool hostfwd_sock_valid;
> +    slirp_os_socket hostfwd_sock;
>  } SlirpState;
>  
>  static struct slirp_config_str *slirp_configs;
> @@ -256,6 +265,12 @@ static void net_slirp_timer_mod(void *timer, int64_t expire_timer,
>  
>  static void net_slirp_register_poll_sock(slirp_os_socket fd, void *opaque)
>  {
> +    SlirpState *s = opaque;
> +
> +    if (s->hostfwd_capture) {
> +        s->hostfwd_sock = fd;
> +        s->hostfwd_sock_valid = true;
> +    }

Rather than assuming the next registered fd will be the listening
socket, I would rather extend libslirp API to return the bound address
itself.

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


