Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768CF606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KtA7IhrH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aJGxCgnA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VFNdiTM1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OH9BUYmPp1cFporFcIOPbpK4m4KXVIJc+MWj8A84WK4=; b=KtA7IhrHghnlE1
	VoBcIOyAR3ZgbCVVl7oeCAS0N6WD5jv1ipb0BW4gg7bv0Xx1G+fbz6lfHJ10X+gPnfjoK95zMlKfE
	nYuKBo1S2HBz9GH10vJXHqynJu7lf21e3aqmz6hPvvVXg3kQuD2cvEaFq/eJzwAYIAks9Ngrc06Oo
	hCY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgL0c-000000007hN-2roy;
	Wed, 23 Dec 2026 11:59:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xgL0b-000000007hH-1Jsj for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:59:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4wwreNLwiIgh7GDb7Ca4K/FQws6RA/WPq3PTg2ub3fE=; b=aJGxCgnA0cHj4kTTj/AbPoDyIp
 sQ81ysXVMm5x/GwsPq2u4OW1D1CJsQXZSb0ATt1ZiN3JYqQ7fw5Hm0V7gvtrYmJLz8FihabBrwyT4
 HSbjCKvmoYQhxClRSu0/GcDuo2/tziNyBmNujg816o+XpmBom6gYdMYEehnfM3soFQoA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4wwreNLwiIgh7GDb7Ca4K/FQws6RA/WPq3PTg2ub3fE=; b=VFNdiTM1XonxC7+uhT4aBdcgoA
 ymsqq6dlpj6YFVXVhcVCH+S9OWcB000K+AeAtTqZUJcdX8kAaVvCFAd8KZ7dhoKS0vy0qBaz6HuU7
 UmhX32GpsUv/JS01UdUsKNXXXgIGo9d73dZ7dR9xusDFpOiofVjY+g3P//Cw4blhLhWI=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgL0Z-000000004tq-1of3 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:59:53 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BNBxinp002948
 for <openvpn-devel@lists.sourceforge.net>; Wed, 23 Dec 2026 12:59:44 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNBxi1R002947
 for openvpn-devel@lists.sourceforge.net; Wed, 23 Dec 2026 12:59:44 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 23 Dec 2026 12:59:22 +0100
Message-ID: <20261223115943.2906-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
References: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xgL0Z-000000004tq-1of3
Subject: [Openvpn-devel] [PATCH v1] gerrit-submit-from-mail.sh: Ensure that
 Change-Id is generated
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

Nicer to have it present directly.
Also make the code slightly cleaner.

Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Yuriy Darnobyt <yura.uddr@gmail.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2453
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2453
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Yuriy Darnobyt <yura.uddr@gmail.com>

        
diff --git a/dev-tools/gerrit-submit-from-mail.sh b/dev-tools/gerrit-submit-from-mail.sh
index ad5775f..058983c 100755
--- a/dev-tools/gerrit-submit-from-mail.sh
+++ b/dev-tools/gerrit-submit-from-mail.sh
@@ -5,6 +5,8 @@
 #    pushed to gerrit. Create it with
 #    git remote add gerrit ssh://<yourgerritusername>@gerrit.openvpn.net:29418/openvpn.git
 # - the master branch does not contain pending commits, move them to branches
+# - the Gerrit commit-msg hook is installed, so that commits get Change-Id on --amend
+#   automatically.
 #
 # Usage:
 # - Pipe mail to this script on stdin
@@ -15,20 +17,27 @@
 
 TARGET_BRANCH=${1:-master}
 SOURCE_DIR=$(dirname $(readlink -e "${BASH_SOURCE[0]}"))
+GIT="git -C $(git -C $SOURCE_DIR rev-parse --show-toplevel)"
 TIMESTAMP=$(date +%Y%m%dT%H%M%S)
 
-git -C $SOURCE_DIR checkout $TARGET_BRANCH
-git -C $SOURCE_DIR checkout -B mail-submit-${TIMESTAMP}
-git -C $SOURCE_DIR am
+$GIT checkout $TARGET_BRANCH
+$GIT checkout -B mail-submit-${TIMESTAMP}
+$GIT am
+
+# Gerrit needs a Change-Id trailer
+if ! $GIT log -n1 --format=%B | grep -qE '^Change-Id: I[0-9a-f]{40}$'; then
+    echo NOTE: Change-Id missing. Amending the commit to create one.
+    $GIT commit --amend --no-edit
+fi
 
 warnings=0
-if git -C $SOURCE_DIR log -n1 --format=%an | grep -q "via Openvpn-devel"; then
+if $GIT log -n1 --format=%an | grep -q "via Openvpn-devel"; then
     echo WARNING: Author contains \"via Openvpn-devel\"
     echo Try to get an actual email-adress from the submitter!
     warnings=$((warnings + 1))
 fi
 
-if ! git -C $SOURCE_DIR log -n1 --format=%b | grep -qi "signed-off-by:"; then
+if ! $GIT log -n1 --format=%b | grep -qi "signed-off-by:"; then
     echo WARNING: Signed-off-by: line missing
     echo Consider adding it.
     warnings=$((warnings + 1))
@@ -36,7 +45,7 @@
 
 if [ "$warnings" -gt 0 ]; then
     echo Please fix the $warnings warnings above before pushing.
-    echo Push the changes with git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH
+    echo Push the changes with $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 else
-    echo git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH
+    echo $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 fi


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
