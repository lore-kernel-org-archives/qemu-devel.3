Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8304606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=PprWk+iD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGZt-00043s-AA; Wed, 09 Dec 2026 07:15:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbGZs-00043Z-1J
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:15:20 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbGZq-0003va-4y
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:15:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=KI8sUcDS37cSryuIuyu3IqxW/tx5yDLZDFIEmMQ/mC8=; b=PprWk+iDah3oUcXhVl1AuNpAU3
 cZ93hsJtT9+lsqEomtX0I9B39C0LMHqNtzL3k55iCrRM+jW7n+sgwvHDGWiB6lhmFjrmK0oOZYPby
 21ovgDGBUNgzdTthlipH3sbLCCUFzTme5fbIuRYjX3JbZEtwZrADVYLpaSRwWIo3Zp69MKPhSHmnh
 KmZyNMotKvfADU77qulrugQ/oVBKTZgeDa8rJo0aX+cV7/5cdCRDzI8jLpqun/hJ7ZKXcHUAkTv3l
 FtjeBXQA7LvfUX+pkQ7/6BAGXcNZ3Pb7JOx0qxJ7efgc/0RSTAHRu92xVdkmdiZuuGlENBZ6SjKMf
 X8kpDMgGqQBtimkCy8xvKnT/w1I+wT8OkeQ2gm57ruzdx6lFzJYlHkIS9C5hazqGGB2DCZBkyzBKj
 U6vwfRyN2Nhpu4j86DG0QsorhUqaPMG/aNJKEUv4kQRSANvQyFf7UiBnlXN1Qjq4RL6r2UkGEDb3+
 5/uN0wJ5TNQotElbGhnJo/DA/hMQH4GpRGxtZaKUVFxads1f3oa3mbHsbbIJLjdmElXh8HZNunmaN
 xjcFcbvCJNIAMlwHCLjbPKQoY4g7NVokkojVeBxEcFdMjeVPC/2uAo5224zliXCCUh4iOpMnhqjHc
 Q1zAFF2NG9qolhF7CTWzFlSGO9QgU7BfAo++7bqWs=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, Niklas Gollenstede <gollenstede@ibr.cs.tu-bs.de>
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH 1/2] 9pfs/local: allow exporting traversable but
 non-readable directories
Date: Wed, 09 Dec 2026 13:15:10 +0100
Message-ID: <3374285.5fSG56mABF@weasel>
In-Reply-To: <20261109155503.2530430-2-gollenstede@ibr.cs.tu-bs.de>
References: <20261109155503.2530430-1-gollenstede@ibr.cs.tu-bs.de>
 <20261109155503.2530430-2-gollenstede@ibr.cs.tu-bs.de>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, 9 November 2026 16:55:02 CET Niklas Gollenstede wrote:
> Exporting directories via 9p that are not readable (`r`) by the current user
> failed for no reason other than requesting read permissions when opening
> directories. Since the resulting directory file descriptors are only to
> operate on child files, passing `O_PATH` (or rather `O_PATH_9P_UTIL`) to
> the open calls fixes this.

Commit log lines must not be longer than 76 characters. So please wrap them.

I just noticed that QEMU's scripts/checkpatch.pl doesn't complain (whereas the 
Linux kernel's script does). However that's really officially required.

Maybe somebody could fix this for QEMU's scripts/checkpatch.pl.

> AI-used-for: root-cause analysis (Claude Opus 5.5)
> Signed-off-by: Niklas Gollenstede <gollenstede@ibr.cs.tu-bs.de>

Please refer to my notes on your cover letter, for how to format these 
properly instead.

I would also appreciate if you add the following lines before your Signed-off-
by: tag on this patch here:

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/1066
Reported-by: Mark Karpeles <https://gitlab.com/magicaltux>

As for the technical part of this patch: it actually looks good to me. Better 
than what Mark originally suggested, as your solution is a more broader, 
generalized approach and cleaner, with less changes as well.

> ---
>  hw/9pfs/9p-local.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/9pfs/9p-local.c b/hw/9pfs/9p-local.c
> index ee592b62f8..3bebebea04 100644
> --- a/hw/9pfs/9p-local.c
> +++ b/hw/9pfs/9p-local.c
> @@ -97,7 +97,8 @@ int local_open_nofollow(FsContext *fs_ctx, const char
> *path, int flags,
> 
>  int local_opendir_nofollow(FsContext *fs_ctx, const char *path)
>  {
> -    return local_open_nofollow(fs_ctx, path, O_DIRECTORY | O_RDONLY, 0);
> +    return local_open_nofollow(fs_ctx, path,
> +                               O_DIRECTORY | O_RDONLY | O_PATH_9P_UTIL, 0);
> }
> 
>  static void renameat_preserve_errno(int odirfd, const char *opath, int
> ndirfd, @@ -526,7 +527,7 @@ static int local_opendir(FsContext *ctx,
>      int dirfd;
>      DIR *stream;
> 
> -    dirfd = local_opendir_nofollow(ctx, fs_path->data);
> +    dirfd = local_open_nofollow(ctx, fs_path->data, O_DIRECTORY | O_RDONLY,
> 0); if (dirfd == -1) {
>          return -1;
>      }
> @@ -1207,7 +1208,7 @@ static int local_statfs(FsContext *s, V9fsPath
> *fs_path, struct statfs *stbuf) {
>      int fd, ret;
> 
> -    fd = local_open_nofollow(s, fs_path->data, O_RDONLY, 0);
> +    fd = local_open_nofollow(s, fs_path->data, O_RDONLY | O_PATH_9P_UTIL,
> 0); if (fd == -1) {
>          return -1;
>      }
> @@ -1471,7 +1472,7 @@ static int local_init(FsContext *ctx, Error **errp)
>  {
>      LocalData *data = g_malloc(sizeof(*data));
> 
> -    data->mountfd = open(ctx->fs_root, O_DIRECTORY | O_RDONLY);
> +    data->mountfd = open(ctx->fs_root, O_DIRECTORY | O_RDONLY |
> O_PATH_9P_UTIL); if (data->mountfd == -1) {
>          error_setg_file_open(errp, errno, ctx->fs_root);
>          goto err;
> --
> 2.54.0





